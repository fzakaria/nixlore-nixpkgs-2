From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSD DNSSec broken after BIND 9.18.0
Date: Sat, 07 Sep 2024 16:12:49 +0000
Message-ID: <169442.c2335750853@nixpkgs.nixlore.dev>
In-Reply-To: <169442@nixpkgs.nixlore.dev>
References: <169442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169442#issuecomment-2335750853
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an ugly fix ... In the file `nixos/modules/services/networking/nsd.nix` replace the single line
```
  dnssecTools = pkgs.bind.override { enablePython = true; };
```
with this big hack
```
  dnssecTools =
    (pkgs.bind.overrideAttrs (_: rec {
      pname = "bind";
      version = "9.16.50";
      patches = [];
      outputs = ["out"]; # These two lines are needed because without them, I get this error:
      postInstall = ""; # error: cycle detected in build of ... in the references of output 'dev' from output 'out'
      postFixup = ''
        sitepackages=$(find $out/lib -name site-packages -print)
        substituteInPlace $out/bin/dnssec-keymgr \
          --replace-fail \
            'import isc.keymgr' \
            "$(printf '%s\n%s\n' \
              'sys.path.insert(1, "'$sitepackages'")' \
              'import isc.keymgr')"
      '';
      src = pkgs.fetchurl {
        url = "https://downloads.isc.org/isc/bind9/${version}/${pname}-${version}.tar.xz";
        hash = "sha256-gW26o8EVAZ8w/OvZ6O+Pdjf0rd6Rx52qCZsDUlWhV5U=";
      };
    }))
    .override {enablePython = true;};
```

I have no idea how it worked without the fixup step before.

If anyone knows a better way to fixup the reference to the python library built by the package, let me know.

It would probably be best to switch to using `ldns.examples` ... it might be difficult to recreate the exact same options the module has now.
