From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poke: 2.3 -> 2.4
Date: Tue, 26 Jul 2022 23:37:03 +0000
Message-ID: <182937.rc930496082@nixpkgs.nixlore.dev>
In-Reply-To: <182937.patch.9f5b96a9e13b@nixpkgs.nixlore.dev>
References: <182937@nixpkgs.nixlore.dev> <182937.patch.9f5b96a9e13b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182937#discussion_r930496082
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

TIL badPlatforms. But if it's expected to work and fails building, should it be marked `broken` instead here?
