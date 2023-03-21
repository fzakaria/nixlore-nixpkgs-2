From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Tue, 21 Mar 2023 18:00:49 +0000
Message-ID: <221861.rc1143805942@nixpkgs.nixlore.dev>
In-Reply-To: <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1143805942
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -54,8 +55,9 @@ python3Packages.buildPythonApplication rec {
>        python-magic progressbar33 pypdf2 tlsh
>      ])
>      ++ lib.optionals stdenv.isLinux [ python3Packages.pyxattr python3Packages.rpm acl cdrkit dtc ]
> +    ++ lib.optionals (enableBloat && enableUnfree) [ apktool ]

does this imply apktool is unfree? according to [the package search](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=apktool) it has [Apache License 2.0](https://spdx.org/licenses/Apache-2.0.html)
