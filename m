From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poke: 2.3 -> 2.4
Date: Wed, 27 Jul 2022 00:37:05 +0000
Message-ID: <182937.rc930520729@nixpkgs.nixlore.dev>
In-Reply-To: <182937.rc930496082@nixpkgs.nixlore.dev>
References: <182937@nixpkgs.nixlore.dev> <182937.rc930496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182937#discussion_r930520729
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -85,10 +104,11 @@ in stdenv.mkDerivation rec {
> [...]
>      description = "Interactive, extensible editor for binary data";
>      homepage = "http://www.jemarch.net/poke";
> +    changelog = "https://git.savannah.gnu.org/cgit/poke.git/plain/ChangeLog?h=releases/poke-${version}";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres kira-bruneau ];
>      platforms = platforms.unix;
> -    changelog = "https://git.savannah.gnu.org/cgit/poke.git/plain/ChangeLog?h=releases/poke-${version}";
> +    badPlatforms = [ "aarch64-darwin" ]; # Undefined symbols for architecture arm64

I mean the difference is semantic - this package is supported, but the build is broken on that system. (i.e. someone can attempt fix it here without porting the app)
