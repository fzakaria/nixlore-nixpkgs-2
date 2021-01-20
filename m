From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minimalist iOS fixes
Date: Wed, 20 Jan 2021 18:21:28 +0000
Message-ID: <110101.rc561178285@nixpkgs.nixlore.dev>
In-Reply-To: <110101.rc561119742@nixpkgs.nixlore.dev>
References: <110101@nixpkgs.nixlore.dev> <110101.rc561119742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110101#discussion_r561178285
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11869,6 +11870,7 @@ in
>      # Can only do this is in the native case, otherwise we might get infinite
>      # recursion if `targetPackages.stdenv.cc.cc` itself uses `gccForLibs`.
>        then targetPackages.stdenv.cc.cc
> +    else if targetPlatform.isiOS then null

Done. If there’s a way to fix gcc compilation instead, that might be preferred - it looks like “real” libs (eg eigen and cxxopts) have some issues being built with the current toolchain (missing header files) after I’ve gotten past these errors. I don’t think a lack of gcc is the issue there, but I don’t 100% understand how building works, so I can’t rule it out.

To be clear, they initially have the same errors as hello, but whereas these changes seem to be sufficient for building hello, more may be needed for libraries which need to link libmath or include <iostream>.
