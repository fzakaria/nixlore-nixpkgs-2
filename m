From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsc-safenet: 10.0.37 -> 10.8.28
Date: Tue, 28 Mar 2023 13:15:28 +0000
Message-ID: <219388.rc1150595123@nixpkgs.nixlore.dev>
In-Reply-To: <219388.rc1149543849@nixpkgs.nixlore.dev>
References: <219388@nixpkgs.nixlore.dev> <219388.rc1149543849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219388#discussion_r1150595123
X-GitHub-Login: RaitoBezarius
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

Yes, I think, we already have the ZIP, so it does not cost us more to do a fetchzip.
