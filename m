From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Wed, 24 May 2023 08:06:45 +0000
Message-ID: <225912.c1560643507@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1560643507
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider something like this:
```nix
{ ..., torch }:

buildPythonPackage {
  pname = "torch";
  # ...
  passthru.tests.gpuTests = torch.overridePythonAttrs (_: {
    requiredSystemFeatures = [ "expose-cuda" ];
  });
  passthru.tests.cudaAvailable = buildPythonPackage {
    # ...
    requiredSystemFeatures = [ "expose-cuda" ];
    checkPhase = ''
      python << EOF
      import torch
      assert torch.cuda.is_available()
      EOF
    '';
  };
  # ...
}
```
Any normal Nix deployment should reject to build `python3Packages.torch.tests.testGpu` because of the unknown system-feature. Meantime, I'm hoping we could either deploy remote builders with `system-features = ... expose-cuda` that manually mount `/dev/...` and `/run/opengl-driver/lib/libcuda.so*`, or otherwise maybe even get a special branch into Nix itself so that it would expose these paths conditionally depending on whether a derivation asks for the "feature". Presumably, these dedicated builders should be able to use GPUs just in the `checkPhase`

Pros: an easy way to maintain a basic test-suite for our packages' GPU functionality within and synchronized with nixpkgs?
Cons: ugly ad hoc hack
