From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Fri, 10 Feb 2023 07:33:46 +0000
Message-ID: <214943.rc1102379865@nixpkgs.nixlore.dev>
In-Reply-To: <214943.rc1102168923@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.rc1102168923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1102379865
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix b/pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix
> @@ -0,0 +1,28 @@
> [...]
> +, qmake
> +, qttools
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qtbase-example-i18n";
> +  inherit (qtbase) version src;

this only works with `src = fetchgit`

qtbase.src is a tar.xz file

```
unpacking sources
unpacking source archive /nix/store/xdlkvzjshjh8q5ym69hb2c9x2qaargqn-qtbase-everywhere-src-6.4.2.tar.xz/examples/widgets/tools/i18n
tar: /nix/store/xdlkvzjshjh8q5ym69hb2c9x2qaargqn-qtbase-everywhere-src-6.4.2.tar.xz/examples/widgets/tools/i18n: Cannot open: Not a directory
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/xdlkvzjshjh8q5ym69hb2c9x2qaargqn-qtbase-everywhere-src-6.4.2.tar.xz/examples/widgets/tools/i18n
```
