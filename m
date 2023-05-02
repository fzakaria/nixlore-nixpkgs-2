From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix KiCad on macOS
Date: Tue, 02 May 2023 21:56:14 +0000
Message-ID: <229468.rc1183086965@nixpkgs.nixlore.dev>
In-Reply-To: <229468.rc1182871819@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev> <229468.rc1182871819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468#discussion_r1183086965
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch b/pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1057,7 +1057,7 @@ if( KICAD_BUILD_I18N )
> + endif()
> + 
> + if( APPLE )
> +-    set( KICAD_OSX_CODESIGN ON
> ++    set( KICAD_OSX_CODESIGN OFF

In that case, we might want to contribute a fix that removes FORCE to upstream.
