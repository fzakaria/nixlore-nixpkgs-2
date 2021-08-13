From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.21.3 -> 1.22.0
Date: Fri, 13 Aug 2021 12:41:54 +0000
Message-ID: <132759.c898431324@nixpkgs.nixlore.dev>
In-Reply-To: <132759@nixpkgs.nixlore.dev>
References: <132759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132759#issuecomment-898431324
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, have not run the tests locally

OfBorg also didn't run the tests for some reason.

This is all a bit unfortunate because the tests fail consistently.  I think kubernetes is just broken on master now.

## Problem 1: --kubelet-https flag was removed

Error in the test logs:

```
machine1 # [   22.006042] kube-apiserver[896]: Error: unknown flag: --kubelet-https
```

Indeed, the `kubelet-https` flag was removed in 1.22: [commit](https://github.com/kubernetes/kubernetes/commit/5d186d0d0c1a2c350c5c6b9cfc58cd3718d5df32).  In case anyone's wondering, there's nothing in the kubernetes [release notes](https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.22.md) about this.

I think the fix is to just remove that option (which defaults to `true`) from apiserver.nix.

## Problem 2: authentication problems

Errors in the test logs:

```
machine1 # [   43.038418] kube-controller-manager[1387]: I0813 12:00:42.792674    1387 serving.go:347] Generated self-signed cert in-memory
machine1 # [   44.832908] kube-scheduler[1419]: I0813 12:00:44.588185    1419 serving.go:347] Generated self-signed cert in-memory

machine1 # [   52.633935] kube-proxy[1311]: E0813 12:00:52.389329    1311 node.go:161] Failed to retrieve node info: nodes "machine1.my.zyx" is forbidden: User "system:kube-proxy" cannot get resource "nodes" in API group "" at the cluster scope

machine1 # [   52.773553] flannel[1341]: E0813 12:00:52.528999    1341 reflector.go:201] github.com/coreos/flannel/subnet/kube/kube.go:307: Failed to list *v1.Node: nodes is forbidden: User "flannel-client" cannot list resource "nodes" in API group "" at the cluster scope

machine1 # [   55.878718] kube-scheduler[1419]: E0813 12:00:55.634212    1419 reflector.go:138] k8s.io/client-go/informers/factory.go:134: Failed to watch *v1beta1.CSIStorageCapacity: failed to list *v1beta1.CSIStorageCapacity: csistoragecapacities.storage.k8s.io is forbidden: User "system:kube-scheduler" cannot list resource "csistoragecapacities" in API group "storage.k8s.io" at the cluster scope
```

I think this might have something with this ominous warning from the [release notes](https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.22.md#deprecation):

```
controller-manager MUST start with --authorization-kubeconfig and --authentication-kubeconfig correctly set to get authentication/authorization working.
```

That said, the [Core Components Page](https://kubernetes.io/docs/reference/access-authn-authz/rbac/#core-component-roles) hasn't been changed, so I think the special `system:kube-proxy` and `system:kube-scheduler` roles should still work.

I've not gotten to the bottom of this yet, but I need to run off now, so saving progress.
