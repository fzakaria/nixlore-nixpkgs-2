From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Tue, 21 Mar 2023 18:19:54 +0000
Message-ID: <221861.rc1143826732@nixpkgs.nixlore.dev>
In-Reply-To: <221861.rc1143805942@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.rc1143805942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1143826732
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

I don't see an unfree dependency in the package definition: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/apktool/default.nix

Can you clarify the situation and add a comment to the code, so it can be understood later?
