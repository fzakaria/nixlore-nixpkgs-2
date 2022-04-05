From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 02:07:46 +0000
Message-ID: <167250.rc842274090@nixpkgs.nixlore.dev>
In-Reply-To: <167250.patch.be32f3d54bc7@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.patch.be32f3d54bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r842274090
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -31,6 +32,21 @@ stdenv.mkDerivation rec {
>        fetchSubmodules = true;
>      };
>  
> +  patches = [

This whole chunk only really adds `fetchpatch` with a fix for cuda 11. The rest is moving `postPatch` and `patches` from the bottom closer to `src`
