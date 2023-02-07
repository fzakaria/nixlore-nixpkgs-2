From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 12:48:27 +0000
Message-ID: <215056.rc1098615620@nixpkgs.nixlore.dev>
In-Reply-To: <215056.rc1098338593@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.rc1098338593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098615620
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix
> @@ -31,6 +32,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

I rather repeat this boilerplate than make mkDerivation more anti-modular. The former will get fixed while the latter will cause problems without enough people noticing or caring.
