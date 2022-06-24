From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micromamba: build on all platforms
Date: Fri, 24 Jun 2022 06:48:16 +0000
Message-ID: <178801.rc905766444@nixpkgs.nixlore.dev>
In-Reply-To: <178801.patch.fcda800ae2a9@nixpkgs.nixlore.dev>
References: <178801@nixpkgs.nixlore.dev> <178801.patch.fcda800ae2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178801#discussion_r905766444
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -63,7 +63,6 @@ stdenv.mkDerivation rec {
>      description = "Reimplementation of the conda package manager";
>      homepage = "https://github.com/mamba-org/mamba";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;

it should be `platforms = platforms.all;`, otherwise neither hydra nor ofborg would build it
