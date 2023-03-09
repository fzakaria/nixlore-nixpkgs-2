From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5/qtbase.nix: add mysqlSupport
Date: Thu, 09 Mar 2023 22:20:26 +0000
Message-ID: <220312.rc1131680159@nixpkgs.nixlore.dev>
In-Reply-To: <220312.patch.773dfa222813@nixpkgs.nixlore.dev>
References: <220312@nixpkgs.nixlore.dev> <220312.patch.773dfa222813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220312#discussion_r1131680159
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -13,12 +13,15 @@
> [...]
>  , withGtk3 ? false, dconf, gtk3
>  
>    # options
>  , libGLSupported ? !stdenv.isDarwin
>  , libGL
> +  # qmake detection for libmysqlclient does not seem to work when cross compiling
> +, mysqlSupport ? libmysqlclient != null && stdenv.hostPlatform == stdenv.buildPlatform
> +, libmysqlclient ? null

```suggestion
, mysqlSupport ? stdenv.hostPlatform == stdenv.buildPlatform
, libmysqlclient
```
