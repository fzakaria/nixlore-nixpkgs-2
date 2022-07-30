From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poke: 2.3 -> 2.4
Date: Sat, 30 Jul 2022 02:47:04 +0000
Message-ID: <182937.rc933721105@nixpkgs.nixlore.dev>
In-Reply-To: <182937.rc930496082@nixpkgs.nixlore.dev>
References: <182937@nixpkgs.nixlore.dev> <182937.rc930496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182937#discussion_r933721105
X-GitHub-Login: kira-bruneau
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

Ok, I've been convinced :sweat_smile:, I wish there was more documentation on this. I opened a PR for this here: #183873.
