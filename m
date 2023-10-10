From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 03:40:40 +0000
Message-ID: <255547.rc1351348329@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350506019@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350506019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1351348329
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -470,90 +558,108 @@ let
> [...]
> +        formatRules = type: pipe cfg.types.${type}.rules [
> +          attrValues
> +          (filter (rule: rule.enable))
> +          (sort (a: b: a.order < b.order))
> +          (map (rule: concatStringsSep " " (
> +            [ type rule.control rule.modulePath ]
> +            ++ map formatModuleArgument rule.args
> +          )))

Added `order` comments in 4995e085152bde3719f01affef1c5a1903d483bf.
