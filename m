From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: add patch for CVE-2023-3750
Date: Wed, 16 Aug 2023 20:03:33 +0000
Message-ID: <249607.patch.0f6abb57db51@nixpkgs.nixlore.dev>
In-Reply-To: <249607@nixpkgs.nixlore.dev>
References: <249607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249607/commits/0f6abb57db5136f1f0464f5669f2e4c9b5eb8889
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 8582a446b0cf..54172659d3ff 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -132,6 +132,11 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.com/libvirt/libvirt/-/commit/6425a311b8ad19d6f9c0b315bf1d722551ea3585.patch";
       sha256 = "sha256-CXO7Xer+mR2ZxSy8aI6Nt1qNSGsjbXu3BxWE20k2TaI=";
     })
+    (fetchpatch {
+      name = "CVE-2023-3750.patch";
+      url = "https://gitlab.com/libvirt/libvirt/-/commit/9a47442366fcf8a7b6d7422016d7bbb6764a1098.patch";
+      sha256 = "sha256-FuFXa4z76Wl1tdMqPgIep1/f4d3lp7JkutCdQmmPiZs=";
+    })
   ] ++ lib.optionals enableZfs [
     (substituteAll {
       src = ./0002-substitute-zfs-and-zpool-commands.patch;
