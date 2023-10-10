From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 03:37:43 +0000
Message-ID: <255547.rc1351346867@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350466110@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350466110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1351346867
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -460,6 +460,94 @@ let
> [...]
> +
> +        description = lib.mdDoc ''
> +          PAM rules for this service.
> +
> +          Attribute keys are the `type` of the rules (one of `account`, `auth`, `password`, `session`).
> +        '';
> +        type = types.attrsOf (types.submodule {
> +          options.rules = mkOption {

Removed the extra option. The format is now `security.pam.services.<service>.rules.<type>.<rule>`.
