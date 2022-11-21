From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zeal:_unstable-2021-12-25_=E2=86=92_unstable-20?= =?utf-8?q?22-10-02?=
Date: Mon, 21 Nov 2022 03:15:28 +0000
Message-ID: <202103.rc1027508108@nixpkgs.nixlore.dev>
In-Reply-To: <202103.patch.b872cd95b090@nixpkgs.nixlore.dev>
References: <202103@nixpkgs.nixlore.dev> <202103.patch.b872cd95b090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202103#discussion_r1027508108
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
> @@ -22,10 +34,10 @@ mkDerivation rec {
>        -e 's@^project.*@project(Zeal VERSION ${version})@'
>    '';
>  
> -  nativeBuildInputs = [ cmake extra-cmake-modules pkg-config ];
> +  nativeBuildInputs = [ cmake extra-cmake-modules pkg-config wrapQtAppsHook ];
>  
>    buildInputs = [
> -    qtbase qtimageformats qtwebengine qtx11extras

`qtx11extras` seems unneeded and is unavailable on qt6 however unsure if it is needed on other platforms.
