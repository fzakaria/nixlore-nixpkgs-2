From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: freeform options
Date: Wed, 30 Aug 2023 04:21:04 +0000
Message-ID: <250538.rc1309621065@nixpkgs.nixlore.dev>
In-Reply-To: <250538.rc1305425340@nixpkgs.nixlore.dev>
References: <250538@nixpkgs.nixlore.dev> <250538.rc1305425340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538#discussion_r1309621065
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/controller-manager.nix b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
> @@ -1,109 +1,64 @@
> [...]
> +          <https://kubernetes.io/docs/reference/command-line-tools-reference/kube-controller-manager>.
> +        All attrs defined here translates directly to flags of syntax `--<name>="<value>"`
> +        which is provided as command line argument to the kube-controller-manager binary.
>        '';
> -      default = null;
> -      type = nullOr int;
> +      type = types.submodule {
> +        freeformType = attrsOf (oneOf [

I think it's OK to find a middle ground here for sure, I agree with both sentiments. In particularly, it's not so much the complex options I'd like to see have some settings and defaults, but the "simple hardening ones", eg. I think we should re-harden bind addresses to avoid participating in the sad statistics of open-to-the-world apiservers etc :)

I don't think a lot of the others are _that_ difficult to port for people, following the release notes.
