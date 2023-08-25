From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Fri, 25 Aug 2023 22:50:15 +0000
Message-ID: <242698.rc1306200735@nixpkgs.nixlore.dev>
In-Reply-To: <242698.rc1305782033@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.rc1305782033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1306200735
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -58,28 +59,24 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "BespokeSynth";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-PN0Q6/gI1PeMaF/8EZFGJdLR8JVHQZfWunAhOIQxkHw=";
> +    rev = "71134ce432dd15ae773cd49ac7c6e436d37e8a46";
> +    hash = "sha256-pEifqbzJYI0EnGRQL0a0hzNkUw4+ZE6mrMGUVngzTZY=";

> I learned the stable version had broken jedi functionality (python autocomplete) on MacOS

If it's easy to figure out which commits fixed this, then you could pull them in and apply them onto 1.2.0:
```nix
patches = [
  # Fixes jedi functionality on Darwin
  # Remove when version > 1.2.0
  (fetchpatch {
    url = "https://github.com/BespokeSynth/bespokesynth/commit/whatevercommitfixesthis.patch";
    hash = "sha256-whateverhashisneededhere=";
  })
];
```
> I skipped updating the version number because I saw it as basically being a hotfix to v1.2.0, but I should probably mark it as unstable

Unless it's an actual release with a tag (or in some other form actually treated by upstream as a release, with or without tag), it should be treated as an unstable commit instead of a release. For pulling in a fix into a release, see above.

> Should I mark it as `v1.2.0-unstable` or would the date of the commit be better?

The above would be preferable IMO. If you want to ditch the applying-patches way, then back to what [the manual](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) says unstable versions should use: `unstable-<YYYY-MM-DD of commit>`
