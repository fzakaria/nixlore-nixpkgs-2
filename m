From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Sun, 24 Sep 2023 07:46:38 +0000
Message-ID: <250792.rc1335139696@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1335139696
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +      default = pkgs.rkvm;
> +      defaultText = literalExpression "pkgs.rkvm";
> +      description = mdDoc ''
> +        The rkvm derivation to use.
> +      '';
> +    };
> +
> +    server = {

Settings for server and client are almost the same.  It would be great if we could avoid this redundancy.  [The frp module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/frp.nix) might be an example.
