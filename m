From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8814au: switch to actively-maintained aircrack driver
Date: Wed, 11 Aug 2021 08:45:06 +0000
Message-ID: <133447.rc686627320@nixpkgs.nixlore.dev>
In-Reply-To: <133447.patch.20a008df186b@nixpkgs.nixlore.dev>
References: <133447@nixpkgs.nixlore.dev> <133447.patch.20a008df186b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133447#discussion_r686627320
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8814au/default.nix b/pkgs/os-specific/linux/rtl8814au/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, kernel }:
>  
> -stdenv.mkDerivation {
> -  pname = "rtl8814au";
> -  version = "${kernel.version}-unstable-2021-05-18";
> +stdenv.mkDerivation rec {
> +  name = "rtl8814au-${kernel.version}-${version}";

why change it to name? this should be done automatically if you leave it as pname
