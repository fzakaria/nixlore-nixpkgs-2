From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CCache: system wide support
Date: Mon, 24 Apr 2023 11:10:56 +0000
Message-ID: <227940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227940
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

**nix-build**
CCache isn't used if the package of a _local derivation_ is built with: `$ nix-build`?

**Home Manager**
Another example is if you use a packages inside _Home Manager_ like `ungoogled-chromium` (local build can be reproduced in the unstable channel or with: `$ sudo nixos-rebuild switch --option substitute false`)?

This can be observed with:
```
$ sudo watch nix-ccache --show-stats
Local storage:
  Cache size (GiB): 0.0 / 5.0 ( 0.00%)
```
### Steps to reproduce

#### nix-build (local derivation example):

1. Config
```nix
# /etc/nixos/ungoogled-chromium-custom/default.nix
{ lib
, stdenv
, fetchurl
, testVersion
, hello
}:

stdenv.mkDerivation rec {
  pname = "ungoogled-chromium-custom";
  version = "2.10";

  src = fetchurl {
    url = "mirror://gnu/hello/hello-${version}.tar.gz";
    sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
  };

  doCheck = true;

  passthru.tests.version =
    testVersion { package = hello; };

  meta = with lib; {
    description = "A program that produces a familiar, friendly greeting";
    longDescription = ''
      GNU Hello is a program that prints "Hello, world!" when you run it.
      It is fully customizable.
    '';
    homepage = "https://www.gnu.org/software/hello/manual/";
    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}";
    license = licenses.gpl3Plus;
    maintainers = [ maintainers.eelco ];
    platforms = platforms.all;
  };
}

# compiler.nix
{ ... }: {
  nix.settings.trusted-users = [ "root" "@wheel" ];

  programs.ccache = {
    enable = true;
    cacheDir = "/var/cache/ccache";
    packageNames = [
      "ungoogled-chromium-custom"
    ];
  };

  nixpkgs.overlays = [
    (self: super: {
      # /nix/store/zhbwh55dsk3ibc7a927kmkk5rcwzwvy3-ungoogled-chromium-custom-2.10
      ungoogled-chromium-custom = super.ungoogled-chromium-custom.override { stdenv = super.ccacheStdenv; };
    })
  ];

  nix.settings.extra-sandbox-paths = [ "/var/cache/ccache" ];
}
```
2. `$ sudo NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'with import <nixpkgs> {}; callPackage /etc/nixos/ungoogled-chromium-custom/default.nix {}'`
3. `$ sudo nix-ccache --show-stats`

#### Home Manager example:
1. Config:
```nix
# compiler.nix
{ ... }: {
  nix.settings.trusted-users = [ "root" "@wheel" ];

  programs.ccache = {
    enable = true;
    cacheDir = "/var/cache/ccache";
    packageNames = [
      "ungoogled-chromium"
    ];
  };

  nix.settings.extra-sandbox-paths = [ "/var/cache/ccache" ];
}

# home.nix
{ pkgs, ... }: {
  imports = [
    <home-manager/nixos>
  ];

  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;

    users.me = {
      home = {
        stateVersion = "22.11";
        packages = with pkgs; [
          ungoogled-chromium
        ];
      };
    };
  };
}
```
2. `$ sudo nixos-rebuild switch`
3. `$ sudo nix-ccache --show-stats`

## Question

Specifying each package to be used in CCache is quite inconvenient especially if you'd like to rebuild the entire system with different cflags

How can we use CCache system wide?

Perhaps the maintainers have any insights or tips @r-burns & @kira-bruneau?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227940
