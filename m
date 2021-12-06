From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Mon, 06 Dec 2021 00:51:12 +0000
Message-ID: <148785.rc762643867@nixpkgs.nixlore.dev>
In-Reply-To: <148785.rc762638948@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.rc762638948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r762643867
X-GitHub-Login: pennae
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

curse priorities using numerically increasing sort order :/

another suggestion:
```
these packages, with their <literal>meta.priority</literal> numerically increased (thus lowering their installation priority):
<programlisting>${defaultPackagesText}</programlisting>
```
