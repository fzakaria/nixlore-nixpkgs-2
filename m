From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 19:50:55 +0000
Message-ID: <101071.rc583120393@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583120393
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,207 @@
> [...]
> +        apply = lib.mapAttrs pkgs.writeText;
> +      };
> +      packages = lib.mkOption {
> +        type = types.listOf types.package;
> +        default = [];
> +        description = "List of packages to be added to AppArmor's include path";
> +      };
> +      enableCache = lib.mkEnableOption ''caching of AppArmor policies

Same as above. Please add a newline here to make this more eye friendly.
