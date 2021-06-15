From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Tue, 15 Jun 2021 16:27:35 +0000
Message-ID: <94032.c861647071@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-861647071
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As proposed I started to create a derivation using the installer of Davinci Resolve. But I got stuck because patchelf is complaining about a library Davinci is shipped with:
```
setting RPATH to: /nix/store/qk7d0b379cac7nik2shvhjx5isxs02x0-davinci-resolve-17.2.1/libs:/nix/store/54klr10i53jdfgn7322mzgza6wsai0q8-gcc-10.3.0-lib/lib/../lib64
patchelf: maximum file size exceeded
Command failed: patchelf --set-rpath /nix/store/qk7d0b379cac7nik2shvhjx5isxs02x0-davinci-resolve-17.2.1/libs:/nix/store/54klr10i53jdfgn7322mzgza6wsai0q8-gcc-10.3.0-lib/lib/../lib64 /nix/store/qk7d0b379cac7nik2shvhjx5isxs02x0-davinci-resolve-17.2.1/libs/libcudnn_cnn_infer.so.8
builder for '/nix/store/7x8039igzsvjvrrn68055g2wyp19d1gi-davinci-resolve-17.2.1.drv' failed with exit code 1
error: build of '/nix/store/7x8039igzsvjvrrn68055g2wyp19d1gi-davinci-resolve-17.2.1.drv' failed
```
Has anyone an idea how to fix this?

My current state:

davinci-resolve/default.nix
``` nix
{ stdenv
, lib
, cacert
, curl
, runCommandLocal
, targetPlatform
, unzip
, appimage-run
, autoPatchelfHook
, addOpenGLRunpath
, libGLU
, alsaLib
, xlibs
}:

stdenv.mkDerivation rec {
  pname = "davinci-resolve";
  version = "17.2.1";

  nativeBuildInputs = [ unzip appimage-run autoPatchelfHook addOpenGLRunpath ];

  # Pretty sure, there are missing dependencies ...
  buildInputs = [ alsaLib libGLU xlibs.libXxf86vm ];

  src = runCommandLocal "${pname}-src.zip"
    rec {
      outputHashMode = "recursive";
      outputHashAlgo = "sha256";
      outputHash = "1wp45g21h76fymsw9qygqmaqbqpnzfb79b4sk5g5nsriyns09qz8";

      impureEnvVars = lib.fetchers.proxyImpureEnvVars;

      nativeBuildInputs = [ curl ];

      # ENV VARS
      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

      DOWNLOADID = "3256e3339ca7410bae00f875716512b5";
      REFERID = "7bdd5d639e6b408ea98ac17504ff94f7";
      SITEURL = "https://www.blackmagicdesign.com/api/register/us/download/${DOWNLOADID}";

      USERAGENT = builtins.concatStringsSep " " [
        "User-Agent: Mozilla/5.0 (X11; Linux ${targetPlatform.linuxArch})"
        "AppleWebKit/537.36 (KHTML, like Gecko)"
        "Chrome/77.0.3865.75"
        "Safari/537.36"
      ];

      REQJSON = ''
        {
          "firstname": "Arch",
          "lastname": "Linux",
          "email": "someone@archlinux.org",
          "phone": "202-555-0194",
          "country": "us",
          "state": "New York",
          "city": "AUR",
          "product": "DaVinci Resolve"
        }
      '';

    } ''
    RESOLVEURL=$(curl \
      -s \
      -H 'Host: www.blackmagicdesign.com' \
      -H 'Accept: application/json, text/plain, */*' \
      -H 'Origin: https://www.blackmagicdesign.com' \
      -H "$USERAGENT" \
      -H 'Content-Type: application/json;charset=UTF-8' \
      -H "Referer: https://www.blackmagicdesign.com/support/download/$REFERID/Linux" \
      -H 'Accept-Encoding: gzip, deflate, br' \
      -H 'Accept-Language: en-US,en;q=0.9' \
      -H 'Authority: www.blackmagicdesign.com' \
      -H 'Cookie: _ga=GA1.2.1849503966.1518103294; _gid=GA1.2.953840595.1518103294' \
      --data-ascii "$REQJSON" \
      --compressed \
      "$SITEURL")

    curl \
      --retry 3 --retry-delay 3 \
      -H "Host: sw.blackmagicdesign.com" \
      -H "Upgrade-Insecure-Requests: 1" \
      -H "$USERAGENT" \
      -H "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
      -H "Accept-Language: en-US,en;q=0.9" \
      --compressed \
      "$RESOLVEURL" \
      > $out
  '';

  # The unpack phase won't generate a directory
  setSourceRoot = ''
    sourceRoot=$PWD
  '';

  installPhase = ''
    runHook preInstall

    export HOME=$PWD/home
    mkdir -p $HOME

    mkdir -p $out
    appimage-run ./DaVinci_Resolve_${version}_Linux.run -i -y -n -C $out

    runHook postInstall
  '';

  dontStrip = true;

  postFixup = ''
    for program in $out/bin/*; do
      isELF "$program" || continue
      addOpenGLRunpath "$program"
    done
  ''
}
```
