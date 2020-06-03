From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add {pkgsMusl,pkgsStatic}.stdenv to build on hydra
Date: Wed, 03 Jun 2020 18:21:39 +0000
Message-ID: <89425.rc434766424@nixpkgs.nixlore.dev>
In-Reply-To: <89425.patch.efeffac28946@nixpkgs.nixlore.dev>
References: <89425@nixpkgs.nixlore.dev> <89425.patch.efeffac28946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89425#discussion_r434766424
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -72,6 +72,9 @@ let
>                jobs.wireshark.x86_64-darwin
>                jobs.transmission-gtk.x86_64-darwin
>  
> +              # Musl
> +              jobs.pkgsMusl.stdenv.x86_64-linux

two things:

- this is in the Darwin-tested jobset, probably should be the nixos one.
- I don't think pkgsMusl is in jobs at all right now, you will need to add it like we do in haskell (https://github.com/NixOS/nixpkgs/pull/89425/files#diff-3f624960077266649716a0472a723f24L181). In this case, we just want pkgsMusl.stdenv, not anything else.
