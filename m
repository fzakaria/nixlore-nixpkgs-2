From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: support cross-compiling TemplateHaskell with GHC via -fexternal-interpreter
Date: Sun, 13 Aug 2023 21:48:41 +0000
Message-ID: <248979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248979
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TemplateHaskell notoriously requires running host code even when cross-compiling. This is realised by telling GHC about a so called iserv via the `-fexternal-interpreter` flag. This iserv can either run on a physical or virtual machine matching the host platform or run via qemu (user) emulation. We should allow for the latter in a convenient way in nixpkgs. `haskell.nix` already supports this and relies on the nixpkgs cross infrastructure, so we can probably compare notes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248979
