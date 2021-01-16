From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Upgrade ocamlformat and ppxlib
Date: Sat, 16 Jan 2021 16:13:28 +0000
Message-ID: <109288.rc558945804@nixpkgs.nixlore.dev>
In-Reply-To: <109288.rc558908773@nixpkgs.nixlore.dev>
References: <109288@nixpkgs.nixlore.dev> <109288.rc558908773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109288#discussion_r558945804
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
> @@ -1,21 +1,30 @@
>  { lib, fetchFromGitHub, buildDunePackage, ocaml
> -, version ? if lib.versionAtLeast ocaml.version "4.07" then "0.15.0" else "0.13.0"
> +, version ? if lib.versionAtLeast ocaml.version "4.07" then "0.18.0" else "0.13.0"

To be precise this currently breaks:

```
dune-release jackline libbap patdiff python37Packages.bap python38Packages.bap python39Packages.bap satysfi
```
