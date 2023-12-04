From: "tomgray" <tomgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux gasket kernel module for google coral tpu devices
Date: Mon, 04 Dec 2023 08:12:07 +0000
Message-ID: <244009.c1838033732@nixpkgs.nixlore.dev>
In-Reply-To: <244009@nixpkgs.nixlore.dev>
References: <244009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244009#issuecomment-1838033732
X-GitHub-Login: tomgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick workaround to get this to build on `nixos-23.11`.

This includes the kernel override discussed above, and uses a later version of the `gasket` upstream that includes support for kernels >= 6.4. Upstream does not seem to add version numbers very frequently, so this uses the first 6 charaters of the git revision as version.

```
{ pkgs, ... }:

let
  gasketRev = "09385d485812088e04a98a6e1227bf92663e0b59";
  gasketPkg = (pkgs.gasket.overrideAttrs (final: prev: {
    version = builtins.substring 0 6 gasketRev;
    src = pkgs.fetchFromGitHub {
      owner = "google";
      repo = "gasket-driver";
      rev = gasketRev;
      hash = "sha256-fcnqCBh04e+w8g079JyuyY2RPu34M+/X+Q8ObE+42i4=";
    };
  })).override {
    kernel = config.boot.kernelPackages.kernel;
  };
in
{
  boot.extraModulePackages = [ gasketPkg ];
}
```
