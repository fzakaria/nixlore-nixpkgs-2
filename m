From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: add support for ARM variants
Date: Sat, 17 Apr 2021 04:31:22 +0000
Message-ID: <119683.patch.4c7ba3fa1ce7@nixpkgs.nixlore.dev>
In-Reply-To: <119683@nixpkgs.nixlore.dev>
References: <119683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119683/commits/4c7ba3fa1ce728e89c695b73f55af5993bfd231d
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

32-bit ARM architectures require a variant field with the ARM version
(e.g. "v5", "v6", or "v7")
---
 pkgs/build-support/docker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 54eb13d38ff3..a713d8c1d567 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -63,6 +63,7 @@ let
   # For the mapping from Nixpkgs system parameters to GOARCH, we can reuse the
   # mapping from the go package.
   defaultArch = go.GOARCH;
+  defaultVariant = go.GOARM;
 
 in
 rec {
@@ -501,6 +502,7 @@ rec {
           pure = writeText "${baseName}-config.json" (builtins.toJSON {
             inherit created config;
             architecture = defaultArch;
+            variant = if defaultVariant != "" then "v${defaultVariant}" else null;
             os = "linux";
           });
           impure = runCommand "${baseName}-config.json"
