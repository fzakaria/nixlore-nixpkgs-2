From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 12 Jan 2022 16:47:20 +0000
Message-ID: <152936.rc783258400@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc777569697@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc777569697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r783258400
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,215 @@
> [...]
> +, pulseSupport     ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
> +, sndioSupport     ? true,                                sndio         ? null
> +, udevSupport      ? stdenv.isLinux,                      udev          ? null
> +}:
> +
> +with lib;
> +let
> +  cpp-jwt-src = fetchFromGitHub {

I'm switching back to fetchSubmodules, we should indeed investigate working with upstream and devendoring in the future.
