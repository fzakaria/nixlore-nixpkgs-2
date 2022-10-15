From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goperf: unstable-2022-09-20 -> unstable-2023-11-08, add updateScript
Date: Sat, 15 Oct 2022 20:43:04 +0000
Message-ID: <196196.patch.fc65d16b7924@nixpkgs.nixlore.dev>
In-Reply-To: <196196@nixpkgs.nixlore.dev>
References: <196196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196196/commits/fc65d16b79249b0620e3bf7feb44df5a35b383f5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the unstable git updater does not bump the go-module vendor hash, hence the crimes
---
 pkgs/development/tools/goperf/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/goperf/default.nix b/pkgs/development/tools/goperf/default.nix
index ed14806aa0a8..ed1a6c1a23b7 100644
--- a/pkgs/development/tools/goperf/default.nix
+++ b/pkgs/development/tools/goperf/default.nix
@@ -1,19 +1,32 @@
 { lib
 , buildGoModule
 , fetchgit
+, writeShellScript
+, unstableGitUpdater
+, sd
 }:
 
 buildGoModule rec {
   pname = "goperf";
-  version = "unstable-2022-09-20";
+  version = "unstable-2023-11-08";
 
   src = fetchgit {
     url = "https://go.googlesource.com/perf";
-    rev = "e8d778a60d07b209c499efb221f76d51f63c6042";
-    hash = "sha256-UuP528n5uAWMJCakc8MP8wlmA6SwMO/IaIqR88pqL7c=";
+    rev = "cb71e802ccb878a069712546879bf26489f0f300";
+    hash = "sha256-1NvrelLsy9lrepttXXnggc0oycC6EgJgU80iXDu3IoI=";
   };
 
-  vendorHash = "sha256-ZIkH3LBzrvqWEN6m4fpU2cmOXup9LLU3FiFooJJtiOk=";
+  vendorHash = "sha256-dJQHqIR6v0yYbxplytkdA98IHtdxnsvi9X6kIESCsB8=";
+
+  passthru.updateScript = writeShellScript "update-goperf" ''
+    export UPDATE_NIX_ATTR_PATH=goperf
+    ${lib.escapeShellArgs (unstableGitUpdater { inherit (src) url; })}
+    set -x
+    oldhash="$(nix-instantiate . --eval --strict -A "goperf.go-modules.drvAttrs.outputHash" | cut -d'"' -f2)"
+    newhash="$(nix-build -A goperf.go-modules --no-out-link 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true)"
+    fname="$(nix-instantiate --eval -E 'with import ./. {}; (builtins.unsafeGetAttrPos "version" goperf).file' | cut -d'"' -f2)"
+    ${lib.getExe sd} --string-mode "$oldhash" "$newhash" "$fname"
+  '';
 
   meta = with lib; {
     description = "Tools and packages for analyzing Go benchmark results";
