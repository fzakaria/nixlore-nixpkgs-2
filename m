From: "reinismu" <reinismu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to enable decklink support in ffmpeg-full
Date: Tue, 14 Nov 2023 16:44:07 +0000
Message-ID: <148203.c1810663598@nixpkgs.nixlore.dev>
In-Reply-To: <148203@nixpkgs.nixlore.dev>
References: <148203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148203#issuecomment-1810663598
X-GitHub-Login: reinismu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh you had this :D I just wrote my own sdk downloader and compiled ffmpeg

```
{ lib
, cacert
, curl
, unzip
, runCommandLocal
, stdenv
, autoPatchelfHook
, libcxx
, libcxxabi
, libGL
, gcc7
}:

stdenv.mkDerivation rec {
  pname = "decklink-sdk";
  version = "12.5a15";

  buildInputs = [
    autoPatchelfHook
    libcxx
    libcxxabi
    libGL
    gcc7.cc.lib
    unzip
  ];

  # yes, the below download function is an absolute mess.
  # blame blackmagicdesign.
  src = runCommandLocal "${pname}-${lib.versions.majorMinor version}-src.zip"
    rec {
      outputHashMode = "recursive";
      outputHashAlgo = "sha256";
      outputHash = "sha256-0YyOh1CJA0l+vvrEnIXVTBvbZm4V/2x2VAXMqAO7DGs=";

      impureEnvVars = lib.fetchers.proxyImpureEnvVars;

      nativeBuildInputs = [ curl unzip ];

      # ENV VARS
      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

      # from the URL that the POST happens to, see browser console
      DOWNLOADID = "359e4b2f20df4547bc443ad90b556968";
      # from the URL the download page where you click the "only download" button is at
      REFERID = "bba2acb06391447db77988db0f2966e2";
      SITEURL = "https://www.blackmagicdesign.com/api/register/us/download/${DOWNLOADID}";

      USERAGENT = builtins.concatStringsSep " " [
        "User-Agent: Mozilla/5.0 (X11; Linux ${stdenv.targetPlatform.linuxArch})"
        "AppleWebKit/537.36 (KHTML, like Gecko)"
        "Chrome/77.0.3865.75"
        "Safari/537.36"
      ];

      REQJSON = builtins.toJSON {
        platform = "Linux";
        policy = true;
        hasAgreedToTerms = true;
        country = "us";
        firstname = "test";
        lastname = "test2";
        email = "test@test.com";
        phone = "1234123";
        street = "2345";
        city = "234";
        zip = "2344";
        state = "Alaska";
        product = "Desktop Video 12.5 SDK";
        origin = "www.blackmagicdesign.com";
      };

    } ''
    RESOLVEURL=$(curl \
      -s \
      -H "$USERAGENT" \
      -H 'Content-Type: application/json;charset=UTF-8' \
      -H "Referer: https://www.blackmagicdesign.com/support/download/$REFERID/Linux" \
      --data-ascii "$REQJSON" \
      --compressed \
      "$SITEURL")

    echo $RESOLVEURL

    curl \
      --retry 3 --retry-delay 3 \
      --compressed \
      "$RESOLVEURL" \
      > $out
  '';

  installPhase = ''
    runHook preInstall

    echo $NIX_BUILD_TOP

    mkdir -p $out/include
    cp -r $NIX_BUILD_TOP/Blackmagic\ DeckLink\ SDK\ 12.5/Linux/include $out

    runHook postInstall
  '';
}
```

```
{ pkgs, ... }:

let
  decklinkSdk = pkgs.callPackage ./blackmagic/decklink-sdk.nix { };

  decklinkFfmpeg = pkgs.ffmpeg.overrideAttrs (oldAttrs: {
    configureFlags = oldAttrs.configureFlags ++ [ "--enable-nonfree" "--enable-decklink" ];
    buildInputs = oldAttrs.buildInputs ++ [
      pkgs.blackmagic-desktop-video
      decklinkSdk
    ];
  });
  
in
{
  environment.extraOutputsToInstall = [ "dev" ];
  
  environment.systemPackages = [ 
    decklinkSdk
    decklinkFfmpeg 
  ];
}
```

Tho I get
```
[Blackmagic DeckLink indev @ 0x1b21200] The "list_devices" option is deprecated: use ffmpeg -sources decklink instead
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
[decklink @ 0x1b20d40] Could not create DeckLink iterator. Make sure you have DeckLink drivers 12.5 or newer installed.
dummy: Immediate exit requested
```

I assume it could be related to `LD_LIBRARY_PATH`. What would be best way to add shared objects to it?
