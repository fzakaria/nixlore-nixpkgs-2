From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: make Espanso.app on darwin
Date: Tue, 13 Jun 2023 00:39:37 +0000
Message-ID: <236412.rc1227376669@nixpkgs.nixlore.dev>
In-Reply-To: <236412.patch.98477c827dec@nixpkgs.nixlore.dev>
References: <236412@nixpkgs.nixlore.dev> <236412.patch.98477c827dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236412#discussion_r1227376669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -105,10 +106,22 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      --replace '"/usr/local/bin/espanso"' '"${placeholder "out"}/bin/espanso"'
> +  '';
> +
>    # Some tests require networking
>    doCheck = false;
> 
> -  postInstall = ''
> +  postInstall = if (!stdenv.isDarwin) then ''

Invert the logic - use `if stdenv.isDarwin then` instead.
