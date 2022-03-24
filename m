From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubent: init at 0.5.1
Date: Thu, 24 Mar 2022 08:35:01 +0000
Message-ID: <165579.c1077368666@nixpkgs.nixlore.dev>
In-Reply-To: <165579@nixpkgs.nixlore.dev>
References: <165579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165579#issuecomment-1077368666
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example output with actually authenticated to k8s cluster:
```
[nix][k8s-context]⋊> kubent
10:32AM INF >>> Kube No Trouble `kubent` <<<
10:32AM INF version v0.5.1 (git sha dev)
10:32AM INF Initializing collectors and retrieving data
10:32AM INF Target K8s version is 1.21.7
10:33AM INF Retrieved 97 resources from collector name=Cluster
10:33AM INF Retrieved 0 resources from collector name="Helm v2"
10:33AM INF Retrieved 172 resources from collector name="Helm v3"
10:33AM INF Loaded ruleset name=custom.rego.tmpl
10:33AM INF Loaded ruleset name=deprecated-1-16.rego
10:33AM INF Loaded ruleset name=deprecated-1-22.rego
10:33AM INF Loaded ruleset name=deprecated-1-25.rego
__________________________________________________________________________________________
>>> Deprecated APIs removed in 1.22 <<<
------------------------------------------------------------------------------------------
KIND                           NAMESPACE     NAME                               API_VERSION                            REPLACE_WITH (SINCE)
MutatingWebhookConfiguration   <undefined>   aks-node-mutating-webhook          admissionregistration.k8s.io/v1beta1   admissionregistration.k8s.io/v1 (1.16.0)
MutatingWebhookConfiguration   <undefined>   aks-webhook-admission-controller   admissionregistration.k8s.io/v1beta1   admissionregistration.k8s.io/v1 (1.16.0)

__________________________________________________________________________________________
>>> Deprecated APIs removed in 1.25 <<<
------------------------------------------------------------------------------------------
KIND                  NAMESPACE             NAME                                           API_VERSION      REPLACE_WITH (SINCE)
PodDisruptionBudget   kube-system           coredns-pdb                                    policy/v1beta1   policy/v1 (1.21.0)
PodSecurityPolicy     prometheus-operator   prometheus-operator-alertmanager               policy/v1beta1   <removed> (1.21.0)
PodSecurityPolicy     prometheus-operator   prometheus-operator-kube-state-metrics         policy/v1beta1   <removed> (1.21.0)
PodSecurityPolicy     prometheus-operator   prometheus-operator-operator                   policy/v1beta1   <removed> (1.21.0)
PodSecurityPolicy     prometheus-operator   prometheus-operator-prometheus                 policy/v1beta1   <removed> (1.21.0)
PodSecurityPolicy     prometheus-operator   prometheus-operator-prometheus-node-exporter   policy/v1beta1   <removed> (1.21.0)

```
