From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: iscan-gt-s600-100 (epkowa Perfect V100 Photo)
Date: Mon, 18 Aug 2025 10:41:23 +0000
Message-ID: <234044.c3196126007@nixpkgs.nixlore.dev>
In-Reply-To: <234044@nixpkgs.nixlore.dev>
References: <234044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234044#issuecomment-3196126007
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, I used
```nix
  s600 = stdenv.mkDerivation rec {
    name = "iscan-gt-s600-bundle";
    version = "2.30.4";

    src = fetchurl {
      urls = [
        "https://download2.ebz.epson.net/iscan/plugin/gt-s600/rpm/x64/iscan-gt-s600-bundle-${version}.x64.rpm.tar.gz"
        "https://web.archive.org/web/https://download2.ebz.epson.net/iscan/plugin/gt-s600/rpm/x64/iscan-gt-s600-bundle-${version}.x64.rpm.tar.gz"
      ];
      sha256 = "/hNWsdXEC8WsmFpWkxZu+55QSaeLQS9Jw4XrUD6t8sY=";
    };

    nativeBuildInputs = [ autoPatchelfHook rpm ];

    installPhase = ''
      cd plugins
      ${rpm}/bin/rpm2cpio iscan-plugin-gt-s600-*.x86_64.rpm | ${cpio}/bin/cpio -idmv
      mkdir $out
      cp -r usr/share $out
      cp -r usr/lib64 $out/lib
      mv $out/share/iscan $out/share/esci
      mv $out/lib/iscan $out/lib/esci
    '';

    passthru = {
      registrationCommand = ''
        $registry --add interpreter usb 0x04b8 0x012d "$plugin/lib/esci/libesint66 $plugin/share/esci/esfw66.bin"
      '';
      hw = "GT-S600, Perfection V100";
    };
    meta = common_meta // { description = "iscan GT-S600 for " + passthru.hw; };
  };
```

but `iscan-gt-s600-bundle` is indeed as necessary already present, so I guess this got solved.

I also checked if `v600` looks as expected, and it does.
