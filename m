From: "Johann Wagner" <johann@wagnerdevelopment.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.testVersion: Fix usage of hyphens within the version argument
Date: Tue, 12 Sep 2023 19:55:07 +0000
Message-ID: <254815.patch.da073295d0c2@nixpkgs.nixlore.dev>
In-Reply-To: <254815@nixpkgs.nixlore.dev>
References: <254815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254815/commits/da073295d0c20e4f264e6a348d8ab1bdfb4a4d33
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 3ff52ed0178c..fc10597e3e12 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -61,7 +61,7 @@
       version ? package.version,
     }: runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
       if output=$(${command} 2>&1); then
-        if grep -Fw "${version}" - <<< "$output"; then
+        if grep -Fw -- "${version}" - <<< "$output"; then
           touch $out
         else
           echo "Version string '${version}' not found!" >&2
