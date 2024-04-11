From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 11 Apr 2024 19:45:54 +0000
Message-ID: <243448.c2050404121@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2050404121
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patmuk I download the tarballs using ```fetchurl```, that way they get added to the store as an archive.

```nix
flutterSource-x86_64-linux = pkgs.fetchurl {
  url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.19.3-stable.tar.xz";
  hash = "sha256-3bcSvlhiga/VGj+W2zaB+Z8kInggHgrjMiwDcG5ABK0=";
};
```
```nix
flutterSource-aarch64-darwin = pkgs.fetchurl {
  url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_3.19.3-stable.zip";
  hash = "sha256-pT4Mdqill8MtPAY9QQ4XVw2lR1brz0CRDbS4MFufhuk=";
};
```
Then I have a linux and a macOS version of the unpack command, which unpacks the archive to the current directory. 
```nix
pkgs.writeShellApplication {
  name = "unpack";

  runtimeInputs = [ pkgs.xz pkgs.gnutar ];

  text = ''
    tar -xvf ${flutterSource-x86_64-linux} -C "$PWD"
  '';
};
```
```nix
pkgs.writeShellApplication {
  name = "unpack";

  text = ''
    unzip ${flutterSource-aarch64-darwin} -d "$PWD"
  '';
};
```
I also have a derivation for the web build, which uses ```flutterSource-x86_64-linux``` and ```flutterSource-aarch64-darwin```. That way the same version of Flutter gets used everywhere. If you don't plan to use Flutter in a derivation, then you could just use a simple shell script for all of this.
