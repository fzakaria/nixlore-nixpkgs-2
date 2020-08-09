From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.11.0 -> 4.12.4
Date: Sun, 09 Aug 2020 12:07:59 +0000
Message-ID: <95002.rc467575832@nixpkgs.nixlore.dev>
In-Reply-To: <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
References: <95002@nixpkgs.nixlore.dev> <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95002#discussion_r467575832
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -8,30 +8,31 @@ with lib;
> [...]
>    # clang<-clang-tools-extra<-clazy.
> -  clang_qt_vendor = llvmPackages_8.clang-unwrapped.overrideAttrs (oldAttrs: {
> +  clang_qt_vendor = llvmPackages_10.clang-unwrapped.overrideAttrs (oldAttrs: {
>      src = fetchgit {
> -      url = "https://code.qt.io/clang/clang.git";
> -      rev = "c12b012bb7465299490cf93c2ae90499a5c417d5";
> -      sha256 = "0mgmnazgr19hnd03xcrv7d932j6dpz88nhhx008b0lv4bah9mqm0";
> +      url = "https://code.qt.io/clang/llvm-project.git";

the repository for their vendored llvm/clang changed, the old one is marked deprecated
