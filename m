From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk-kmods: init at 2021-04-21
Date: Tue, 08 Jun 2021 19:56:24 +0000
Message-ID: <126060.rc647751392@nixpkgs.nixlore.dev>
In-Reply-To: <126060.rc647549096@nixpkgs.nixlore.dev>
References: <126060@nixpkgs.nixlore.dev> <126060.rc647549096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126060#discussion_r647751392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk-kmods/default.nix b/pkgs/os-specific/linux/dpdk-kmods/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchurl, kernel }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dpdk-kmods";
> +  version = "2021-04-21";
> +
> +  src = fetchurl {
> +    url = "http://git.dpdk.org/dpdk-kmods/snapshot/dpdk-kmods-e13d7af77a1bf98757f85c3c4083f6ee6d0d2372.tar.xz";

I should probably use fetchzip here actually. fetchzip should be actually faster than fetchgit.
