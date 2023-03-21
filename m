From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 21 Mar 2023 21:20:23 +0000
Message-ID: <221652.c1478594840@nixpkgs.nixlore.dev>
In-Reply-To: <221652@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#issuecomment-1478594840
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah shoot, so while Triton may be bundled with their distribution when installing using pip, because Nixpkgs' python builder prevents that, we need to make sure we install it.

@junjihashimoto you'll probably have to add a `triton-bin` package: https://download.pytorch.org/whl/triton/.

After that's added you'll need to update the `torch-bin` derivation with it.

Seems like with the following it at least builds torch and torchvision successfully. Haven't tried any tests though.

```nix
(final: prev: {
  python3Packages = prev.python3Packages.overrideScope (pfinal: pprev: {
    triton-bin = pprev.buildPythonPackage {
      version = "2.0.0";
      pname = "triton";
      format = "wheel";
      dontStrip = true;
      pythonRemoveDeps = [ "cmake" "torch" ];
      nativeBuildInputs = [
        prev.lit
        pprev.pythonRelaxDepsHook
      ];
      propagatedBuildInputs = [
        pprev.filelock
      ];
      src = prev.fetchurl {
        name = "triton-2.0.0-1-cp310-cp310-manylinux2014_x86_64.manylinux_2_17_x86_64.whl";
        url = "https://download.pytorch.org/whl/triton-2.0.0-1-cp310-cp310-manylinux2014_x86_64.manylinux_2_17_x86_64.whl";
        hash = "sha256-OIBu6WY/Sw981keQ6WxXk3QInlj0mqxKZggSGqVeJQU=";
      };
    };
    torch-bin = pprev.torch-bin.overrideAttrs (oldAttrs: {
      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
        prev.lit
      ];
      propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
        pprev.sympy
        pprev.jinja2
        pprev.networkx
        pprev.filelock
        pfinal.triton-bin
      ];
    });
    torchvision-bin = pprev.torchvision-bin.overrideAttrs (oldAttrs: {
      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
        prev.lit
      ];
    });
  });
})
```
