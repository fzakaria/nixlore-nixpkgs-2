From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Wed, 25 Jan 2023 17:33:36 +0000
Message-ID: <212600.rc1086946784@nixpkgs.nixlore.dev>
In-Reply-To: <212600.rc1086937218@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev> <212600.rc1086937218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1086946784
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -40,41 +48,43 @@ stdenv.mkDerivation rec {
> [...]
> -  NIX_CFLAGS_COMPILE = [
> -    # https://github.com/djpohly/dwl/issues/186
> -    "-Wno-error=unused-result"
> -  ];
> -
> -  dontConfigure = true;
> +  configurePhase = let
> +    config-nix.mk = substituteAll {

Thinking a little better, I will try to use make flags.
