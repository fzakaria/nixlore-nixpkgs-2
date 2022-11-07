From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt514.qt5.qtwebengine: fix build
Date: Mon, 07 Nov 2022 15:21:40 +0000
Message-ID: <200027.rc1015554711@nixpkgs.nixlore.dev>
In-Reply-To: <200027.patch.418dc9b79c4c@nixpkgs.nixlore.dev>
References: <200027@nixpkgs.nixlore.dev> <200027.patch.418dc9b79c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200027#discussion_r1015554711
X-GitHub-Login: SuperSandro2000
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

If we keep those I think we can get around the mass rebuild. Also this should maybe go to staging-next.
