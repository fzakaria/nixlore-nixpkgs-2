From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mfc5890cn{lpr,cupswrapper}: init
Date: Thu, 23 Mar 2023 15:11:13 +0000
Message-ID: <221924.rc1146350643@nixpkgs.nixlore.dev>
In-Reply-To: <221924.patch.38ac9d077aab@nixpkgs.nixlore.dev>
References: <221924@nixpkgs.nixlore.dev> <221924.patch.38ac9d077aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221924#discussion_r1146350643
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "mfc5890cncupswrapper";
> +  version = "1.1.2-2";
> +
> +  src = fetchurl {
> +    url = "https://download.brother.com/welcome/dlf006170/${pname}-${version}.i386.deb";
> +    sha256 = "111qggyb18mbspwmidbkxsy55jdfagl66qmrv9zsvz9x3p6b1q2h";

Can we use an SRI hash and `hash` instead of `sha256` here? Building this package should give you an SRI-hash if you are on a reasonably new nix version.
