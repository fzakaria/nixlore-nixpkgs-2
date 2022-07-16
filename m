From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Sat, 16 Jul 2022 18:22:45 +0000
Message-ID: <180865.rc922707518@nixpkgs.nixlore.dev>
In-Reply-To: <180865.rc922588682@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev> <180865.rc922588682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#discussion_r922707518
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/boron/default.nix b/pkgs/development/interpreters/boron/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "boron";
> +  version = "2.0.8";
> +
> +  src = fetchgit {

I believe the tarball is better for the purposes of Nixpkgs.

Sometimes an "officially released" tarball is different from a raw Git-fetched code. Many projects run cleanup and preparation scripts as part of "tarballing" process.
Indeed it can be indirectly seen in many Nix packages that use `autoreconfHook` - they almost always come from raw `fetchFromGitHub`s that do not create `configure` scripts but keep the autoconf machinery.

On the other hand, if the tarball contents are byte-identical to the raw git, I believe the tarball is a better bet because it requires less dependencies.
All else being the same, the tarball can be fetched using curl (in the innards of `fetchurl`) and unpacked with the typical tar-zip tools already provided by `stdenv`, whereas `fetchgit` brings git.

Let me know if this makes sense.
