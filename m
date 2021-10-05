From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ponyc: 0.42.0 -> 0.44.0, pony-corral: 0.5.3 -> 0.5.4, pony-stable: removal
Date: Tue, 05 Oct 2021 20:37:04 +0000
Message-ID: <140189.rc722665807@nixpkgs.nixlore.dev>
In-Reply-To: <140189.rc720875348@nixpkgs.nixlore.dev>
References: <140189@nixpkgs.nixlore.dev> <140189.rc720875348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140189#discussion_r722665807
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -26,22 +26,23 @@ stdenv.mkDerivation (rec {
> [...]
>      (substituteAll {
>        src = ./make-safe-for-sandbox.patch;
> -      googletest = fetchurl {
> -        url = "https://github.com/google/googletest/archive/release-1.8.1.tar.gz";
> -        sha256 = "17147961i01fl099ygxjx4asvjanwdd446nwbq9v8156h98zxwcv";
> +      googletest = fetchFromGitHub {
> +        owner = "google";
> +        repo = "googletest";

The reason for the set version is that gtest versions higher than the one they specified are broken on freebsd (which is a supported platform for the language).

It is a build-time dependency only so as long as it builds on the platforms that nix supports there's no reason why we can't use nix's version.

(Obviously - if there was a nix on freebsd that would be a different question)

I can make that change now.
