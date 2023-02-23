From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torchvision: Does not use the same compiler as torch when building with CUDA
Date: Thu, 23 Feb 2023 21:46:54 +0000
Message-ID: <217913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217913
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Unlike `torch`, `torchvision` does not explicitly set the C/C++ compiler when building with CUDA. This is problematic because we can end up linking libraries built by different versions of the compiler built with different language standards. Additionally, we can potentially end up using a compiler which isn't supported by the version of NVCC being used.

`torch` does this in the `preConfigure` phase:

https://github.com/NixOS/nixpkgs/blob/e5bde651a57cb4e136797d794acf33fce4110eea/pkgs/development/python-modules/torch/default.nix#L148-L151

`torchvision` can do it in the same place or in `preBuild`:

https://github.com/NixOS/nixpkgs/blob/e5bde651a57cb4e136797d794acf33fce4110eea/pkgs/development/python-modules/torchvision/default.nix#L47-L50

### Notify maintainers

@ericsagnes

cc @NixOS/cuda-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-200.fc37.x86_64, Fedora Linux, 37 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.14.0pre20230208_ec78896`
 - channels(connorbaker): `"nixpkgs"`
 - nixpkgs: `/home/connorbaker/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217913
