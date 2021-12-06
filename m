From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Mon, 06 Dec 2021 00:48:19 +0000
Message-ID: <148785.rc762643374@nixpkgs.nixlore.dev>
In-Reply-To: <148785.rc762638948@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.rc762638948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r762643374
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

Sounds good to me, though increasing `meta.priority` actually [lowers the priority](https://nixos.org/manual/nix/stable/command-ref/nix-env.html?highlight=priority#description-1) so it might be confusing as well.
