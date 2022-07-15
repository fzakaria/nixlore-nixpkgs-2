From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: fix bug with qt build
Date: Fri, 15 Jul 2022 21:12:34 +0000
Message-ID: <180565.rc922519456@nixpkgs.nixlore.dev>
In-Reply-To: <180565.rc917316813@nixpkgs.nixlore.dev>
References: <180565@nixpkgs.nixlore.dev> <180565.rc917316813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180565#discussion_r922519456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -31,6 +33,10 @@ python3.pkgs.buildPythonApplication rec {
>      tabulate
>    ]);
>  
> +  preFixup = ''
> +    wrapQtApp "$out/bin/anime" --prefix PATH : ${lib.makeBinPath propagatedBuildInputs}
> +  '';

Double wrapping shouldn't be done on any platform.
