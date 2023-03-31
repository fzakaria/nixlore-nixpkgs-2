From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Fri, 31 Mar 2023 01:58:07 +0000
Message-ID: <223271.rc1153939771@nixpkgs.nixlore.dev>
In-Reply-To: <223271.rc1153240022@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.rc1153240022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1153939771
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qttools.nix b/pkgs/development/libraries/qt-6/modules/qttools.nix
> @@ -3,12 +3,17 @@
> [...]
>  }:
>  
>  qtModule {
>    pname = "qttools";
> +  buildInputs = [
> +    llvmPackages.libclang
> +    llvmPackages.llvm
> +  ];

It's necessary for `qdoc`
https://github.com/qt/qttools/blob/4d75d3393b1e6c16d53d7d2a28001f7e1c6ddc99/configure.cmake#L54
