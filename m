From: "aplund" <aplund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-drivers: Brother HL-L3230CDW driver version 1.0.2-0
Date: Tue, 28 Mar 2023 08:06:58 +0000
Message-ID: <222837.rc1150193754@nixpkgs.nixlore.dev>
In-Reply-To: <222837.rc1149868516@nixpkgs.nixlore.dev>
References: <222837@nixpkgs.nixlore.dev> <222837.rc1149868516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222837#discussion_r1150193754
X-GitHub-Login: aplund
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

I can't figure out a good solution here.  The distributed files in /opt are in a bit of a strange arrangement which I can't figure out.  I basically did the same thing as the other brother CUPS drivers.
