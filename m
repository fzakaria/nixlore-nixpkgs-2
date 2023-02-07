From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 08:37:55 +0000
Message-ID: <215056.rc1098338593@nixpkgs.nixlore.dev>
In-Reply-To: <215056.patch.f0636c60556e@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.patch.f0636c60556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098338593
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix
> @@ -31,6 +32,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

Since this is always the same, wouldn't it be simpler (but potentially world rebuilding) to add it to `stdenv.mkDerivation` ?
