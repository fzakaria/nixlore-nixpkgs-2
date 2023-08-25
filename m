From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: freeform options
Date: Fri, 25 Aug 2023 09:28:48 +0000
Message-ID: <250538.rc1305425340@nixpkgs.nixlore.dev>
In-Reply-To: <250538.patch.b07ce6f8994f@nixpkgs.nixlore.dev>
References: <250538@nixpkgs.nixlore.dev> <250538.patch.b07ce6f8994f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538#discussion_r1305425340
X-GitHub-Login: Ma27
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

Before that we had a typed API for a lot of stuff with validation on eval time for free for that. Wouldn't it make sense to add what existed before in here and work with `mkRenamedOptionModule`? This has two advantages: first, we keep the nice properties of validation from the module system and second it'd be way easier for folks to migrate their configuration (right now this will be rather painful).
