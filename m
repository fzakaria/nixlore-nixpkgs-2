From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Wed, 03 Apr 2024 02:37:08 +0000
Message-ID: <153386.rc1548838052@nixpkgs.nixlore.dev>
In-Reply-To: <153386.patch.2a931126f123@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev> <153386.patch.2a931126f123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#discussion_r1548838052
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aeolus/default.nix b/pkgs/applications/audio/aeolus/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>      libX11 libXft readline
>    ];
>  
> -  patchPhase = ''sed "s@ldconfig.*@@" -i source/Makefile'';
> +  patchPhase = ''sed "s@ldconfig.*@@" -i ${src.name}/Makefile'';

The default `name` of the FOD produced by `fetchurl` is the basename of the URL, with file name extension included. In this case, it is currently `"aeolus-0.10.4.tar.bz2"`, and the sensible value is `"aeolus-0.10.4"`.

In my opinion, commands in phases should respect `"$sourceRoot"`, so that overriding with `src` from a different fetcher is possible. I'll put the discussion under the RFC PR.
