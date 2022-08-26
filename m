From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Fri, 26 Aug 2022 13:56:42 +0000
Message-ID: <178289.rc956070806@nixpkgs.nixlore.dev>
In-Reply-To: <178289.rc914602947@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev> <178289.rc914602947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#discussion_r956070806
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -1,156 +1,67 @@
> [...]
> -  installPhase = let
> -    steam-run = (steam.override {
> -      extraPkgs = p: buildInputs;
> -    }).run;
> -  in ''
>      prefix=$out/opt/kingsoft/wps-office
>      mkdir -p $out
>      cp -r opt $out

`opt/kingsoft/wps-office/office6/` is a mix of libraries, executable binary, and configuration files，it‘s not easy to separate. Especially wps is a closed source software, we can't know how it loads plugins. So I think we should keep opt
