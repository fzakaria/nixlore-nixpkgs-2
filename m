From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Thu, 23 Mar 2023 00:08:06 +0000
Message-ID: <221861.rc1145539606@nixpkgs.nixlore.dev>
In-Reply-To: <221861.rc1141115703@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.rc1141115703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1145539606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -54,8 +55,9 @@ python3Packages.buildPythonApplication rec {
>        python-magic progressbar33 pypdf2 tlsh
>      ])
>      ++ lib.optionals stdenv.isLinux [ python3Packages.pyxattr python3Packages.rpm acl cdrkit dtc ]
> +    ++ lib.optionals (enableBloat && enableUnfree) [ apktool ]

I just moved it within the enableBloat conditional path
