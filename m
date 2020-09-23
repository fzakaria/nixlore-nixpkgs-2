From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Wed, 23 Sep 2020 17:36:40 +0000
Message-ID: <91766.rc493770887@nixpkgs.nixlore.dev>
In-Reply-To: <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r493770887
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  NIX_LDFLAGS = stdenv.lib.optional stdenv.isDarwin "-framework Foundation";
> +
> +  installPhase = let extension = if stdenv.isDarwin then "app" else "deb-exe";
> +    in "install -Dm555 lgpt.${extension} $out/bin/lgpt";
> +
> +  meta = with stdenv.lib; {
> +    description = "A music tracker similar to lsdj optimised to run on portable game consoles";

[Should](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes) end with a period.
