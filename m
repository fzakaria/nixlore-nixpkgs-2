From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Tue, 21 Mar 2023 20:02:45 +0000
Message-ID: <219815.rc1143931318@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1141160585@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1141160585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1143931318
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pytest
> +, pythonOlder
> +, cudaSupport ? false
> +, cudatoolkit

> but I think there is a valid usecase for people who want to overwrite with torch-bin (doesn't require compilation), but doesn't have passthru for cudaCapabilities.

IIRC, newer torch binaries use CUDA redistributables from PyPi. If they haven't moved over to that yet, then their builder is still using bash scripts to manually copy libraries into their binary :(

There's a hardcoded set of supported capabilities for each version of PyTorch. You can find them here: https://github.com/pytorch/pytorch/blob/49444c3e546bf240bed24a101e747422d1f8a0ee/torch/utils/cpp_extension.py#L1751-L1752.

Because it's a binary distributions and not "built" with Nixpkgs, the CUDA capabilities supported by the binary aren't tied to what we specify in our config.

For that reason I'd recommend you use the same logic `torch/default.nix` has. (Those versions are actually sourced from that same file!)

> as for the odd symbol error, I am already getting that with opencv4, as it is compiled with stdenv.cc gcc 12, and cudatoolkit uses gcc 11. I will give it another go.

I have a PR open which should help with that: https://github.com/NixOS/nixpkgs/pull/221370.

> i assume gcc 12.2 is from stdenv

That's right, it is :(

I know that error well. It's from here: https://github.com/pytorch/pytorch/blob/49444c3e546bf240bed24a101e747422d1f8a0ee/torch/utils/cpp_extension.py#L415. (Related discussion on whether checks like that should be removed when included in Nixpkgs: https://github.com/NixOS/nixpkgs/issues/221564#issuecomment-1478486895.)

That's odd that you're getting it though, since the `torchvision` derivation should correctly set the CC/CXX environment variables to the right compiler: https://github.com/NixOS/nixpkgs/blob/e400f93529cb4ad6e095e42b17b303f5003f6f26/pkgs/development/python-modules/torchvision/default.nix#L65-L72.

With respect to your nix file can you try doing something like the following instead? Substitute whatever capability is appropriate for your device (though using just one does make it a lot faster to rebuild stuff from source!).

```nix
with import ../nixpkgs {
  config = {
    allowUnfree = true;
    cudaSupport = true;
    cudaCapabilities = [ "8.6" ];
  };
};
```

I think it was choosing the wrong compiler because `cudaSupport` wasn't explicitly set to `true`.

Let me know how that works!
