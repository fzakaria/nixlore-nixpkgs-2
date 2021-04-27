From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.1.1 -> 3.1.3
Date: Tue, 27 Apr 2021 12:13:46 +0000
Message-ID: <120755.rc621148907@nixpkgs.nixlore.dev>
In-Reply-To: <120755.patch.e412f7325149@nixpkgs.nixlore.dev>
References: <120755@nixpkgs.nixlore.dev> <120755.patch.e412f7325149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120755#discussion_r621148907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/frescobaldi/default.nix b/pkgs/misc/frescobaldi/default.nix
> @@ -19,6 +19,12 @@ buildPythonApplication rec {
>  
>    nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
>  
> +  # Needed because source is fetched from git
> +  preBuild = ''
> +    make -C i18n
> +    make -C linux

do we want to add -j$NIX_BUILD_CORES here?
