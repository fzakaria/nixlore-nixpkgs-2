From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Tue, 23 May 2023 22:01:20 +0000
Message-ID: <221861.rc1203069742@nixpkgs.nixlore.dev>
In-Reply-To: <221861.rc1141115703@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.rc1141115703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1203069742
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -54,8 +55,9 @@ python3Packages.buildPythonApplication rec {
>        python-magic progressbar33 pypdf2 tlsh
>      ])
>      ++ lib.optionals stdenv.isLinux [ python3Packages.pyxattr python3Packages.rpm acl cdrkit dtc ]
> +    ++ lib.optionals (enableBloat && enableUnfree) [ apktool ]

Done
