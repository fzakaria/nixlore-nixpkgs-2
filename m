From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Mon, 06 Jul 2020 18:34:10 +0000
Message-ID: <91634.rc450408015@nixpkgs.nixlore.dev>
In-Reply-To: <91634.rc448773612@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.rc448773612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r450408015
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  libusb1,
> +  libzip,
> +  openssl,
> +  pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "nxpmicro-mfgtools";

Thanks for the changes. There was a small syntax error that caused evaluation to fail, so I fixed that. I also used `nixpkgs-fmt` to format the derivation.

I think the prefix may be better here. As you say, `mfgtools` is very generic. I don't think there will be another package with the same name, but with the prefix it's easier to recognize and quickly find.
