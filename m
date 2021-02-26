From: "timclemons" <timclemons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: conan 1.2.7 is not supported on darwin
Date: Fri, 26 Feb 2021 17:39:31 +0000
Message-ID: <114490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114490
X-GitHub-Login: timclemons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**
Attempting to install conan with nix-env on Mac OS X errors out with the following message:
```
error: Package ‘conan-1.27.0’ in /nix/store/90hd7lpqpy81a3zx179995k93sxyy91i-nixpkgs-21.05pre272691.04ac9dcd311/nixpkgs/pkgs/development/tools/build-managers/conan/default.nix:98 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i conan`

**Expected behavior**
As Mac OS X is a supported platform for conan, it's expected that it would install.

**Additional context**
This appears to be due to conan's dependency on the python3-distro package, which only compiles on Linux architectures.

**Notify maintainers**
@jonringer @drewrisinger @HaoZeke

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(tclemons): `"nixpkgs-21.05pre272691.04ac9dcd311"`
 - channels(root): `"nixpkgs-20.09pre213040.f77e057cda6"`
 - nixpkgs: `/Users/tclemons/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114490
