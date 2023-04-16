From: "aplund" <aplund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-drivers: Brother HL-L3230CDW driver version 1.0.2-0
Date: Sun, 16 Apr 2023 21:23:45 +0000
Message-ID: <222837.rc1168026952@nixpkgs.nixlore.dev>
In-Reply-To: <222837.rc1149868516@nixpkgs.nixlore.dev>
References: <222837@nixpkgs.nixlore.dev> <222837.rc1149868516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222837#discussion_r1168026952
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

I have borrowed from other brother cups driver pkgs to deal with this issue.  In their infinite wisdom, brother uses the path in /opt to get information about which driver it is using and then to load the associated configuration.  I have patched most of this insanity like other packages, but I don't believe one can just rearrange the paths as the paths into /opt are hardcoded into resources of the binaries.  The solution involve using libredirect for file operations and sed on the output to always point into the store.
