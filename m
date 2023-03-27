From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-drivers: Brother HL-L3230CDW driver version 1.0.2-0
Date: Mon, 27 Mar 2023 23:04:43 +0000
Message-ID: <222837.rc1149868259@nixpkgs.nixlore.dev>
In-Reply-To: <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
References: <222837@nixpkgs.nixlore.dev> <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222837#discussion_r1149868259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hll3230cdw/default.nix b/pkgs/misc/cups/drivers/hll3230cdw/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ cups perl ];
> +  nativeBuildInputs = [ dpkg ];
> +
> +  inherit src;
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    dpkg-deb -x "$src" "$out"

unpacking should always be done in unpackPhase. Please see unpackCmd, too.
