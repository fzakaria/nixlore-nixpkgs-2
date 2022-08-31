From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_aws-sdk-cpp:_unpin_i686_instead_remove_failing_?= =?utf-8?q?test_and_mark_broken_w=E2=80=A6?=
Date: Wed, 31 Aug 2022 13:49:19 +0000
Message-ID: <188983.rc959611855@nixpkgs.nixlore.dev>
In-Reply-To: <188983.rc959607243@nixpkgs.nixlore.dev>
References: <188983@nixpkgs.nixlore.dev> <188983.rc959607243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188983#discussion_r959611855
X-GitHub-Login: fabianhjr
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

It could be narrowed down to suppress deprecation warnings though
