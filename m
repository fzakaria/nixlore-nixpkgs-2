From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Metrics job failure blocks nixpkgs-unstable
Date: Fri, 29 May 2020 06:58:57 +0000
Message-ID: <89152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89152
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Metrics job fails for nixpkgs:trunk https://hydra.nixos.org/build/120792505

I think it's the following command where it fails:
```
$ nix-env -f . -qa --drv-path --meta --xml --show-trace

error: while querying the derivation named 'chunkwm-0.4.9':
while evaluating the attribute 'buildInputs' of the derivation 'chunkwm-0.4.9' at /home/freddy/Code/libraries/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'apple-framework-Cocoa' at /home/freddy/Code/libraries/nixpkgs/pkgs/os-specific/darwin/apple-sdk/default.nix:57:5:
while evaluating the attribute '__propagatedImpureHostDeps' of the derivation 'apple-framework-AppKit' at /home/freddy/Code/libraries/nixpkgs/pkgs/os-specific/darwin/apple-sdk/default.nix:57:5:
attribute '__propagatedImpureHostDeps' missing, at /home/freddy/Code/libraries/nixpkgs/pkgs/os-specific/darwin/apple-sdk/default.nix:191:36
```

cc @NixOS/darwin-maintainers  @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89152
