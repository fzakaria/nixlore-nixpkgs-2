From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.1.1 -> 3.1.3
Date: Tue, 27 Apr 2021 13:23:58 +0000
Message-ID: <120755.rc621204292@nixpkgs.nixlore.dev>
In-Reply-To: <120755.rc621148907@nixpkgs.nixlore.dev>
References: <120755@nixpkgs.nixlore.dev> <120755.rc621148907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120755#discussion_r621204292
X-GitHub-Login: eduardosm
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

They run in less than 5 seconds, so I don't think it is worth.
