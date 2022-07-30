From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poke: 2.3 -> 2.4
Date: Sat, 30 Jul 2022 02:37:20 +0000
Message-ID: <182937.rc933719290@nixpkgs.nixlore.dev>
In-Reply-To: <182937.rc930496082@nixpkgs.nixlore.dev>
References: <182937@nixpkgs.nixlore.dev> <182937.rc930496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182937#discussion_r933719290
X-GitHub-Login: AndersonTorres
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

`broken` is a Boolean value. I treat `broken = isDarwin` as _"well, it is not working because of some Darwin quirk"_.

On the other hand `badPlatforms` is because the software is not made to build on it. An example would be run ZSNES on an ARM machine - because ZSNES is made in x86 assembly.

As far as I remember, badPlatforms is used by Hydra in order to not try tro build on those bad platforms.
