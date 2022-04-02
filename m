From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ensure that `torchvision` uses the same `cudatoolkit` version as `pytorch`
Date: Sat, 02 Apr 2022 17:12:35 +0000
Message-ID: <166948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166948
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As pointed out [here](https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086656590), it's possible for the builds of pytorch and torchvision to use different cudatoolkit versions. We should eliminate this possibility in the same way that we eliminate the possibility of conflicting cudatoolkit versions when building pytorch:

https://github.com/NixOS/nixpkgs/blob/484bf4b741634c18e8b5fb68311782ba2d85f08b/pkgs/development/python-modules/pytorch/default.nix#L37-L38

There are two possible solutions:
* Create a `pytorch_compat_cudatoolkit` alias, similar to what TF does.
* Add cudatoolkit to the passthru of pytorch and then add asserts to the torchvision derivation. This has been proposed by @FRidh [here](https://github.com/NixOS/nixpkgs/blob/484bf4b741634c18e8b5fb68311782ba2d85f08b/pkgs/development/python-modules/pytorch/default.nix#L37-L38). Personally, I also think this is the best course of action.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166948
