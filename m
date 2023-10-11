From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Wed, 11 Oct 2023 02:15:37 +0000
Message-ID: <255547.rc1353840237@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1352829559@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1352829559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1353840237
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -6,6 +6,92 @@
> [...]
> +        };
> +        order = mkOption {
> +          type = types.int;
> +          description = lib.mdDoc ''
> +            Order of this rule in the service file. Rules are arranged in ascending order of this value.
> +
> +            ::: {.warning}
> +            The `order` values for the built-in rules are subject to change. If you assign a constant value to this option, a system update could silently reorder your rule. You could be locked out of your system, or your system could be left wide open. When using this option, set it to a relative offset from another rule's `order` value:

Not strictly necessary, but I think it's good to point out why fixed order values can be dangerous.
