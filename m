From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sat, 11 Nov 2023 17:08:45 +0000
Message-ID: <245394.rc1390255100@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1390255100
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -1252,55 +1251,30 @@ in
> [...]
> +          { assertion = let s = cfg.settings."meta.sr.ht::billing"; in
> +                        s.enabled == "yes" -> (s.stripe-public-key != null && s.stripe-secret-key != null);
> +            message = "If meta.sr.ht::billing is enabled, the keys must be defined.";
> +          }
> +        ];
> +        environment.systemPackages = optional cfg.meta.enable
> +          (pkgs.writeShellScriptBin "metasrht-manageuser" ''
> +            set -eux

another one `set -x` that could potentially be dropped
