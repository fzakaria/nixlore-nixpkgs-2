From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Mon, 06 Dec 2021 00:19:24 +0000
Message-ID: <148785.rc762638948@nixpkgs.nixlore.dev>
In-Reply-To: <148785.patch.0eaf46a1dc96@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.patch.0eaf46a1dc96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r762638948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -41,12 +41,17 @@ let
> [...]
> +      "rsync"
> +      "strace"
> +    ];
> +  defaultPackages =
> +    map
> +      (n: let pkg = pkgs.${n}; in setPrio ((pkg.meta.priority or 5) + 3) pkg)
> +      defaultPackageNames;
> +  defaultPackagesText = "[ ${concatMapStringsSep " " (n: "pkgs.${n}") defaultPackageNames } ]";

Not mentioning the priority change possibly confusing?
