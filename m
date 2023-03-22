From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages: torch-bin and friends should move to `autoPatchelfHook` and `autoAddOpenGLRunpathHook`
Date: Wed, 22 Mar 2023 04:49:51 +0000
Message-ID: <222473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222473
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

#### What

The following packages should move to using `autoPatchelfHook` and `autoAddOpenGLRunpathHook`:

- https://github.com/NixOS/nixpkgs/blob/c2111b6f27d057ab227e7a1341ea750c0cc76b7f/pkgs/development/libraries/science/math/libtorch/bin.nix#L7-L8
- https://github.com/NixOS/nixpkgs/blob/c2111b6f27d057ab227e7a1341ea750c0cc76b7f/pkgs/development/python-modules/torch/bin.nix#L9-L12
- https://github.com/NixOS/nixpkgs/blob/c2111b6f27d057ab227e7a1341ea750c0cc76b7f/pkgs/development/python-modules/torchaudio/bin.nix#L41
- https://github.com/NixOS/nixpkgs/blob/c2111b6f27d057ab227e7a1341ea750c0cc76b7f/pkgs/development/python-modules/torchvision/bin.nix#L9

#### Why

In addition to `autoPatchelfHook` being the preferred way to package binaries (<https://nixos.wiki/wiki/Packaging/Binaries#Using_AutoPatchelfHook>), the `autoAddOpenGLRunpathHook` should allow us to remove boilerplate phases like: https://github.com/NixOS/nixpkgs/blob/c2111b6f27d057ab227e7a1341ea750c0cc76b7f/pkgs/development/python-modules/torch/bin.nix#L55-L63

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222473
