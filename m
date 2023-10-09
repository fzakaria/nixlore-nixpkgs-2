From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 16:10:45 +0000
Message-ID: <255547.rc1350506019@nixpkgs.nixlore.dev>
In-Reply-To: <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350506019
X-GitHub-Login: infinisil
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

It would be really nice to render the `order` of each rule above itself, so that one can just look at `/etc/pam.d/*` to see the values.
