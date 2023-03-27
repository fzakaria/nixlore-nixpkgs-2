From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-drivers: Brother HL-L3230CDW driver version 1.0.2-0
Date: Mon, 27 Mar 2023 23:05:13 +0000
Message-ID: <222837.rc1149868516@nixpkgs.nixlore.dev>
In-Reply-To: <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
References: <222837@nixpkgs.nixlore.dev> <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222837#discussion_r1149868516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hll3230cdw/default.nix b/pkgs/misc/cups/drivers/hll3230cdw/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  inherit src;
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    dpkg-deb -x "$src" "$out"
> +    mkdir -p "$out/usr/lib/cups/filter"
> +    ln -s "$out/opt/brother/Printers/hll3230cdw/cupswrapper/brother_lpdwrapper_hll3230cdw" \
> +      "$out/usr/lib/cups/filter/brother_lpdwrapper_hll3230cdw"

Do we need to use usr/lib? Can't we just use lib? Also why do we need opt? Can we just copy the file into the final location straight away?
