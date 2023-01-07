From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeezelite: add gpio support
Date: Sat, 07 Jan 2023 19:51:54 +0000
Message-ID: <190378.rc1064040566@nixpkgs.nixlore.dev>
In-Reply-To: <190378.patch.029c0a92881a@nixpkgs.nixlore.dev>
References: <190378@nixpkgs.nixlore.dev> <190378.patch.029c0a92881a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190378#discussion_r1064040566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squeezelite/default.nix b/pkgs/applications/audio/squeezelite/default.nix
> @@ -67,7 +68,8 @@ stdenv.mkDerivation {
>      ++ optional opusSupport "-DOPUS"
>      ++ optional pulseSupport "-DPULSEAUDIO"
>      ++ optional resampleSupport "-DRESAMPLE"
> -    ++ optional sslSupport "-DUSE_SSL";
> +    ++ optional sslSupport "-DUSE_SSL"
> +    ++ optional gpioSupport "-DGPIO";

Why not turn this always on without an option? It does not need an extra dependency and the binary size is not increasing significantly, right?
