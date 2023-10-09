From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 18:24:21 +0000
Message-ID: <255547.rc1350658824@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350460906@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350460906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350658824
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -460,6 +460,94 @@ let
> [...]
> +        visible = false;
> +
> +        description = lib.mdDoc ''
> +          PAM rules for this service.
> +
> +          Attribute keys are the `type` of the rules (one of `account`, `auth`, `password`, `session`).
> +        '';
> +        type = types.attrsOf (types.submodule {

Indeed that would be nice, but for now I think it's fine with the duplication in the manual. This does have the benefit of making the documentation more obvious, and it also makes sure you can't have a typo in the key.
