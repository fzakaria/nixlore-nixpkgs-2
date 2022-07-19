From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: All pods crashing with latest version
Date: Tue, 19 Jul 2022 08:47:12 +0000
Message-ID: <181790.c1188775699@nixpkgs.nixlore.dev>
In-Reply-To: <181790@nixpkgs.nixlore.dev>
References: <181790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181790#issuecomment-1188775699
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collinarnett @superherointj 

- Can you access kubernetes service?
- Can you get a describe from restarting pods? (exec `kubectl describe pod $POD -n $NAMESPACE`)
- Can you check that you have `flannel` interface? (exec `ip a | grep flannel`)
- Can you check kubernetes events? In special for SandboxChanged. (exec `kubectl get events | grep SandboxChanged`)
- Can you check if other pods can run ok? (exec `kubectl create deployment nginx --image=nginx --replicas=10 --port=80`)
- Can you check iptables version? (exec `iptables --version`)

To try to access kubernetes service you can use the following command:

```
kubectl run -it --rm=True --restart=Never -n default --image alpine tmpshell -- sh
```

Once inside, do a `apk add curl` and `curl -kv https://kubernetes` or `curl -kv https://10.43.0.1`.

In my test, pods fail to access K8S API Server, which is a little bit strange, so maybe I am missing something (just copied the K3S NixOS Wiki entry).

In the case of OP, what is strange to me is SIGTERM at coredns and local path provisioner.
