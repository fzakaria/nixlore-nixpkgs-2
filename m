From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Sun, 03 Dec 2023 21:41:33 +0000
Message-ID: <245379.rc1413212517@nixpkgs.nixlore.dev>
In-Reply-To: <245379.rc1413182641@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.rc1413182641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1413212517
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -1,8 +1,20 @@
> [...]
>  qtModule {
>    pname = "qttools";
>    propagatedBuildInputs = [ qtbase qtdeclarative ];
> +  buildInputs = lib.optionals withClang [
> +    llvmPackages.libclang
> +    llvmPackages.libllvm
> +  ];
>    outputs = [ "out" "dev" "bin" ];

Why not do that in a separate PR, across all of the Qt5 modules at once, where you wouldn't have to deal with it having to go through staging? I don't disagree with fixing the order, but this feels like the wrong PR to chain it to :confused:.

Edit: FWIW Qt6 modules have the same formatting, so there's even more to fix.
