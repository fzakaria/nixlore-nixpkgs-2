From: "Johann Wagner" <johann@wagnerdevelopment.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.testVersion: Fix usage of hyphens within the version argument
Date: Tue, 12 Sep 2023 22:23:44 +0000
Message-ID: <254829.patch.4eb6b7ed2366@nixpkgs.nixlore.dev>
In-Reply-To: <254829@nixpkgs.nixlore.dev>
References: <254829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254829/commits/4eb6b7ed2366f4a3ed4f9e4e0bce6505bdf286c9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da073295d0c20e4f264e6a348d8ab1bdfb4a4d33)
---
 pkgs/build-support/testers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 190ce72d0e63..1f66f5831476 100644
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
