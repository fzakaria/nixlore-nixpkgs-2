From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Wed, 11 Oct 2023 02:09:54 +0000
Message-ID: <255547.rc1353837818@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1352841410@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1352841410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1353837818
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -470,90 +578,116 @@ let
> [...]
> +          attrValues
> +          (filter (rule: rule.enable))
> +          (sort (a: b: a.order < b.order))
> +          (ensureUniqueOrder type)
> +          (map (rule: concatStringsSep " " (
> +            [ type rule.control rule.modulePath ]
> +            ++ map formatModuleArgument rule.args
> +            ++ [ "# ${toString rule.order}" ]

Added in 43f7cb4a95436d58a0fe40ff501d42085d676691.
