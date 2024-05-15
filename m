From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Wed, 15 May 2024 18:14:31 +0000
Message-ID: <255783.c2113157680@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2113157680
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I have not experienced data corruption on node shutdown so far, but it's true that node shutdown isn't flawless. If you want to make sure that all containers on a node are terminated **properly** (if possible) before the node shuts down, you should use the [graceful node shutdown](https://kubernetes.io/docs/concepts/cluster-administration/node-shutdown/#graceful-node-shutdown) feature, as mentioned by @euank. I use it for all nodes and am very satisfied. You could do this by configuring the kubelet accordingly, something along the lines (not tested)

```diff
- services.k3s.extraFlags = toString [
-  "--kubelet-arg="shutdownGracePeriod=30s"
-  "--kubelet-arg="shutdownGracePeriodCriticalPods=10s"
-];
+ {
+  services.k3s.extraFlags = "--kubelet-arg=config=/etc/rancher/k3s/kubelet-config.yaml";
+  environment.etc."rancher/k3s/kubelet-config.yaml" = {
+    text = builtins.toJSON {
+      apiVersion = "kubelet.config.k8s.io/v1beta1";
+      kind = "KubeletConfiguration";
+      shutdownGracePeriod = "30s";
+      shutdownGracePeriodCriticalPods = "10s";
+    };
+  };
+}
```

The killall script isn't so graceful and will just send `SIGKILL` to all containerd processes that were spawned by k3s. This should also happen at some point during shutdown, so I'm not sure that the killall script will fix whatever causes your corruption.

There is also an [issue](https://github.com/rancher/local-path-provisioner/issues/179) with [local path provisioner v0.0.26](https://github.com/rancher/local-path-provisioner/releases/tag/v0.0.26), which is used by default by the latest k3s release,  that lets it ignore shutdown requests. The underlying [issue](https://github.com/kubernetes-sigs/sig-storage-lib-external-provisioner/issues/155) originates from the sig-storage-lib-external-provisioner dependency and is there already fixed on master (by [#159](https://github.com/kubernetes-sigs/sig-storage-lib-external-provisioner/pull/159)). However, there is no release including the fix and it was also not backported so far, although there is a corresponding [issue](https://github.com/kubernetes-sigs/sig-storage-lib-external-provisioner/pull/162). The whole thing affected me in the sense that systemd run into a timeout when shutting down the local-path-provisioner pod, I haven't noticed it to cause any data corruption. Anyway, if this also is an issue for you, I'm happy to provide a patch that let's you build a fixed local-path-provisioner container image.

EDIT: Thanks to @yajo for pointing out that the configuration snippet would never work (the quotes weren't even valid...). I copied the working config from his [comment](https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2230357277)
