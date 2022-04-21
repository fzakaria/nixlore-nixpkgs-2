From: "vkhougaz-sonatype" <vkhougaz-sonatype@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVpn3
Date: Thu, 21 Apr 2022 23:24:09 +0000
Message-ID: <120116.c1105851335@nixpkgs.nixlore.dev>
In-Reply-To: <120116@nixpkgs.nixlore.dev>
References: <120116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120116#issuecomment-1105851335
X-GitHub-Login: vkhougaz-sonatype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a draft at packaging, it only seems to work using latest unstable at the time of this comment:

```
{ fetchgit
, stdenv

# buildtime
, pkg-config
, autoconf
, automake
, lz4
, jsoncpp
, glib
, libuuid
, libcap_ng
, tinyxml-2
, openssl
, autoconf-archive
, git

# runtime
, python3
}:
stdenv.mkDerivation rec {
    pname = "openvpn3";
    version = "v17_beta";

    src = fetchgit {
        url = "https://github.com/OpenVPN/openvpn3-linux.git";
        rev = "079e9da7f66f5cca59cf80ba8c548f0dedd433db";
        sha256 = "0gh7hwrp94zzszfnmh4bhwjjs6ncrq5ks0rkr6105laxwk29aqnr";
        deepClone = true;
    };

    preConfigure = ''
    ./bootstrap.sh
    patchShebangs --build \
        configure \
        openvpn3-core/scripts/version
    '';

    # https://aur.archlinux.org/packages/openvpn3#comment-858807
    preBuild = ''
    sed -i 's:gio-unix-2.0/gio/gunixconnection.h:glib-2.0/gio/gunixsocketaddress.h:g' src/netcfg/netcfg-device.hpp
    '';

    nativeBuildInputs = [ pkg-config git ];

    buildInputs = [
        autoconf
        autoconf-archive
        automake
        lz4
        jsoncpp
        glib
        libuuid
        libcap_ng
        tinyxml-2
        openssl
    ];

    propagatedbuildinputs = [ python3 ];
}
```

It's amazing how quickly these packagings accumulate hacks and seds and shebang patches
