From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Tue, 02 Aug 2022 11:04:02 +0000
Message-ID: <183093.rc935427600@nixpkgs.nixlore.dev>
In-Reply-To: <183093.rc931021305@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.rc931021305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r935427600
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -2,33 +2,49 @@
> [...]
> -    installShellCompletion --cmd cmctl \
> -      --bash <($out/bin/cmctl completion bash) \
> -      --fish <($out/bin/cmctl completion fish) \
> -      --zsh <($out/bin/cmctl completion zsh)
> +    $out/bin/cmctl completion bash > cmctl.bash
> +    $out/bin/cmctl completion zsh  > cmctl.zsh
> +    $out/bin/cmctl completion fish > cmctl.fish
> +    installShellCompletion cmctl.{bash,zsh,fish}

So by "runtime completions" I mean CLI completions whereby suggestions are derived at runtime, rather than just the static sub-command suggestions. In `cmctl`s case, this is Kubernetes resources.

As an example, if I type the following command and press  `<TAB>`, I get suggestions for the current list of Namespaces:
```terminal
$ cmctl approve -n
another-namespace   cert-manager        default             kube-node-lease     kube-public         kube-system         local-path-storage  my-namespace
```
This functionality was missing before this PR, and pressing `<TAB>` wouldn't show anything.
