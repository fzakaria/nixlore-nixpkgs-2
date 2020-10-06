From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multilockscreen: init at 1.0.0
Date: Tue, 06 Oct 2020 03:12:23 +0000
Message-ID: <99688.rc499982013@nixpkgs.nixlore.dev>
In-Reply-To: <99688.patch.0f69d69dc4ea@nixpkgs.nixlore.dev>
References: <99688@nixpkgs.nixlore.dev> <99688.patch.0f69d69dc4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99688#discussion_r499982013
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/multilockscreen/default.nix b/pkgs/misc/screensavers/multilockscreen/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp multilockscreen $out/bin/multilockscreen
> +    wrapProgram "$out/bin/multilockscreen" --prefix PATH : "${binPath}"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "multilockscreen is a wrapper script for i3lock-color. It allows you to cache background images for i3lock-color with a variety of different effects and adds a stylish indicator.";

According to https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes , `description` is meant to be short.

Can you please shorten this description, possibly by moving some of it into `longDescription`?
