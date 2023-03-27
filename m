From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsc-safenet: 10.0.37 -> 10.8.28
Date: Mon, 27 Mar 2023 17:40:14 +0000
Message-ID: <219388.rc1149592326@nixpkgs.nixlore.dev>
In-Reply-To: <219388.rc1149543849@nixpkgs.nixlore.dev>
References: <219388@nixpkgs.nixlore.dev> <219388.rc1149543849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219388#discussion_r1149592326
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
> @@ -1,22 +1,31 @@
> [...]
> -  src = fetchurl {
> -    url = "https://storage.spidlas.cz/public/soft/safenet/SafenetAuthenticationClient-core-${version}_amd64.deb";
> -    sha256 = "1r9739bhal7ramj1rpawaqvik45xbs1c756l1da96din638gzy5l";
> -  };
> +  version = "10.8.28";
> +
> +  # extract debian package from larger zip file
> +  src = runCommand "sac.deb" {

The only argument against fetchzip is that this way we only unpack the one file we need, and not the others we don't. If the extra size of the intermediate build outputs isn't too much of a cost to pay for standardization, I'll make that change.
