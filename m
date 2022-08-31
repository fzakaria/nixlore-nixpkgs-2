From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_aws-sdk-cpp:_unpin_i686_instead_remove_failing_?= =?utf-8?q?test_and_mark_broken_w=E2=80=A6?=
Date: Wed, 31 Aug 2022 15:24:40 +0000
Message-ID: <188983.rc959724907@nixpkgs.nixlore.dev>
In-Reply-To: <188983.rc959607243@nixpkgs.nixlore.dev>
References: <188983@nixpkgs.nixlore.dev> <188983.rc959607243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188983#discussion_r959724907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -94,9 +99,6 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optional (apis != ["*"])
>      "-DBUILD_ONLY=${lib.concatStringsSep ";" apis}";
>  
> -  # fix build with gcc9, can be removed after bumping to current version
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
> -

~~If I would need to guess I would say darwin because it has the opposite of a minimal stdenv. Also I tested if this builds on x86_86-linux which it did that why I dropped the compile flag.~~

I only tested this change against master, not staging-next where it is missing now. Adding back.

> Can you elaborate on how `aws-sdk-cpp` is related to building stdenv?

I think only ``[eval-lib-tests](https://gist.github.com/GrahamcOfBorg/568af3b2bcab109f289afe12e980c179#file-ofborg-eval-lib-tests)`` is failing, not stdenv.
