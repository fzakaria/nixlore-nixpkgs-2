From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: widevine-cdm arm64
Date: Wed, 21 Feb 2024 08:58:40 +0000
Message-ID: <220828.c1956175922@nixpkgs.nixlore.dev>
In-Reply-To: <220828@nixpkgs.nixlore.dev>
References: <220828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220828#issuecomment-1956175922
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make widevine work on aarch64 using the same sources and commands as the asahi widevine installer.
I think one could avoid downloading the whole chromeos image.
I will make a PR when I find more free time. In the meantime:

```nix
{ stdenvNoCC
, fetchFromGitHub
, fetchurl
, python3
, squashfsTools
, nspr
}:
let
  widevine-installer = fetchFromGitHub {
    owner = "AsahiLinux";
    repo = "widevine-installer";
    rev = "7a3928fe1342fb07d96f61c2b094e3287588958b";
    sha256 = "sha256-XI1y4pVNpXS+jqFs0KyVMrxcULOJ5rADsgvwfLF6e0Y=";
  };
  lacros-image = fetchurl {
    url =
      let
        distfiles_base = "https://commondatastorage.googleapis.com/chromeos-localmirror/distfiles";
        lacros_name = "chromeos-lacros-arm64-squash-zstd";
        lacrosVersion = "120.0.6098.0";
      in
      "${distfiles_base}/${lacros_name}-${lacrosVersion}";
    hash = "sha256-OKV8w5da9oZ1oSGbADVPCIkP9Y0MVLaQ3PXS3ZBLFXY=";
  };
in
stdenvNoCC.mkDerivation {
  name = "widevine";
  version = "4.10.2662.3";

  dontUnpack = true;
  dontBuild = true;

  buildInputs = [ python3 squashfsTools ];

  installPhase = ''
    mkdir $out
    unsquashfs -q ${lacros-image} 'WidevineCdm/*'
    python3 ${widevine-installer}/widevine_fixup.py squashfs-root/WidevineCdm/_platform_specific/cros_arm64/libwidevinecdm.so $out/libwidevinecdm.so
    mv squashfs-root/WidevineCdm/manifest.json $out/
    mv squashfs-root/WidevineCdm/LICENSE $out/
    patchelf --add-rpath ${nspr}/lib $out/libwidevinecdm.so 
  '';
}
```

This will propably need some structural adapting to play well with the expected browser formats.
For example, firefox should be:

```nix
  programs.firefox.profiles.default.settings = {
    "media.gmp-widevinecdm.version" = pkgs.widevinecdm-aarch64.version;
    "media.gmp-widevinecdm.visible" = true;
    "media.gmp-widevinecdm.enabled" = true;
    "media.gmp-widevinecdm.autoupdate" = false;
    "media.eme.enabled" = true;
    "media.eme.encrypted-media-encryption-scheme.enabled" = true;
  };

  home.file."firefox-widevinecdm" = {
    enable = true;
    target = ".mozilla/firefox/default/gmp-widevinecdm";
    source = pkgs.runCommandLocal "firefox-widevinecdm" { } ''
      out=$out/${pkgs.widevinecdm-aarch64.version}
      mkdir -p $out
      ln -s ${pkgs.widevinecdm-aarch64}/manifest.json $out/manifest.json
      ln -s ${pkgs.widevinecdm-aarch64}/libwidevinecdm.so $out/libwidevinecdm.so
    '';
    recursive = true;
  };

```
