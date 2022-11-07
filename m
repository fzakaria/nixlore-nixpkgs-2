From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt514.qt5.qtwebengine: fix build
Date: Mon, 07 Nov 2022 17:01:14 +0000
Message-ID: <200027.rc1015673811@nixpkgs.nixlore.dev>
In-Reply-To: <200027.rc1015554711@nixpkgs.nixlore.dev>
References: <200027@nixpkgs.nixlore.dev> <200027.rc1015554711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200027#discussion_r1015673811
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -44,9 +44,9 @@ qtModule {
>    # which cannot be set at the same time as -Wformat-security
>    hardeningDisable = [ "format" ];
>  
> -  postPatch = ''
> +  postPatch =
> +    lib.optionalString (lib.versionAtLeast qtCompatVersion "5.15") ''
>      # Patch Chromium build tools
> -    (

Alright, thanks. Done
