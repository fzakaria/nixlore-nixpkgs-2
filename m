From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocprim: init at 2.11.0-5.3.1
Date: Thu, 03 Nov 2022 12:59:58 +0000
Message-ID: <197337.c1302064088@nixpkgs.nixlore.dev>
In-Reply-To: <197337@nixpkgs.nixlore.dev>
References: <197337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197337#issuecomment-1302064088
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn’t have much time yet to look at all the PRs, I hope I get more time next week.

One thing, that I was missing for a long time is running tests for gpu packages (ROCm, amdvlk, etc.). As you noted, using the nixos test framework doesn’t work, because the VM can’t access GPUs.

However, we can also run tests outside a VM and make hardware accessible to derivations with `--option extra-sandbox-paths '/sys'`.

Here’s an example for a simple OpenCL test. I guess it would benefit from pulling part of that out into a “framework” like `make-test-python.nix`.
The test can be run with `sudo nix-build --option extra-sandbox-paths '/sys' nixos/tests/rocm-opencl.nix`.
```nix
{
  system ? builtins.currentSystem,
  pkgs ? import ../.. { inherit system; },
  ...
} @ args:
let
  lib = pkgs.lib;
in
pkgs.stdenv.mkDerivation {
  # name = "test-run-${config.name}";
  name = "test-run-rocm-opencl";

  requiredSystemFeatures = [ "nixos-test" ];

  # TODO Use callPackage so we can take packages as arguments?
  nativeBuildInputs = with pkgs; [ clinfo ];

  OCL_ICD_VENDORS = "${pkgs.rocm-opencl-icd}/etc/OpenCL/vendors/";

  # TODO Testing graphics drivers also needs /dev/dri, so make this configurable?
  buildCommand = ''
    mkdir -p $out

    if [[ ! -e /sys ]]; then
      echo 'Run this test as *root* with `--option extra-sandbox-paths '/sys'` and a GPU'
      exit 1
    fi

    # Run test
    # Test fails if the number of platforms is 0
    clinfo | grep -E 'Number of platforms * [1-9]'
  '';

  # passthru = config.passthru;

  meta = with lib.maintainers; {
    maintainers = [ Flakebi ];
  };
}
```
