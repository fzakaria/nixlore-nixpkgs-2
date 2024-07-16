From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Tue, 16 Jul 2024 08:48:09 +0000
Message-ID: <255783.c2230357277@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2230357277
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

⚠️ This configuration from https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2113157680 won't work:

> ```nix
> services.k3s.extraFlags = toString [
>   "--kubelet-arg="shutdownGracePeriod=30s"
>   "--kubelet-arg="shutdownGracePeriodCriticalPods=10s"
> ];
> ```

[The docs](https://kubernetes.io/blog/2021/04/21/graceful-node-shutdown-beta/#how-do-i-use-it) say it clearly:

> To configure these options, you edit the kubelet configuration file that is passed to kubelet via the --config flag

Instead, use this one:

```nix
{
  services.k3s.extraFlags = "--kubelet-arg=config=/etc/rancher/k3s/kubelet-config.yaml";
  environment.etc."rancher/k3s/kubelet-config.yaml" = {
    text = builtins.toJSON {
      apiVersion = "kubelet.config.k8s.io/v1beta1";
      kind = "KubeletConfiguration";
      shutdownGracePeriod = "30s";
      shutdownGracePeriodCriticalPods = "10s";
    };
  };
}
