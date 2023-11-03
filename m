From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: rename from tor-browser-bundle-bin
Date: Fri, 03 Nov 2023 23:55:19 +0000
Message-ID: <256941.rc1382293226@nixpkgs.nixlore.dev>
In-Reply-To: <256941.patch.2ef30b978859@nixpkgs.nixlore.dev>
References: <256941@nixpkgs.nixlore.dev> <256941.patch.2ef30b978859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256941#discussion_r1382293226
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser/default.nix b/pkgs/applications/networking/browsers/tor-browser/default.nix
> @@ -459,21 +459,11 @@ stdenv.mkDerivation rec {
> [...]
> -      the `/nix/store`.
> -    '';
> +    description = "Privacy-focused browser routing traffic through the Tor network";
>      homepage = "https://www.torproject.org/";
>      changelog = "https://gitweb.torproject.org/builders/tor-browser-build.git/plain/projects/tor-browser/Bundle-Data/Docs/ChangeLog.txt?h=maint-${version}";
>      platforms = attrNames sources;
>      maintainers = with maintainers; [ felschr panicgh joachifm hax404 ];
> -    mainProgram = "tor-browser";

Actually, I think either `nix run` or `lib.getExe` now give a warning when used on a package without the explicit `mainProgram`
