From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix shebangs in auto-generated android toolchain scripts.
Date: Fri, 19 Mar 2021 17:24:51 +0000
Message-ID: <115229.rc597854388@nixpkgs.nixlore.dev>
In-Reply-To: <115229.rc588911420@nixpkgs.nixlore.dev>
References: <115229@nixpkgs.nixlore.dev> <115229.rc588911420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115229#discussion_r597854388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -14,6 +14,9 @@ deployAndroidPackage {
>    patchInstructions = lib.optionalString (os == "linux") (''
>      patchShebangs .
>  
> +    # Fix the shebangs of the auto-generated scripts.
> +    sed -i 's|#!/bin/bash|#!${pkgs.bash}/bin/bash|' $(pwd)/build/tools/make_standalone_toolchain.py

> I used $(pwd) because it was specifically used right below, too.

But it is the exact same as if you would start with the directory right away.
