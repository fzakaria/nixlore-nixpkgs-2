From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing-python.nix: Add skipFormatter
Date: Sat, 08 May 2021 14:22:56 +0000
Message-ID: <122197.patch.8aede709ef72@nixpkgs.nixlore.dev>
In-Reply-To: <122197@nixpkgs.nixlore.dev>
References: <122197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122197/commits/8aede709ef72beece1f45bb7eed98a4d05cf6143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing-python.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 6497b897eafd..52fc685c6937 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -83,8 +83,10 @@ rec {
     { testScript
     , enableOCR ? false
     , name ? "unnamed"
-      # Skip linting (mainly intended for faster dev cycles)
+      # Skip linting (not advisable)
     , skipLint ? false
+      # Skip formatting check
+    , skipFormatter ? false
     , passthru ? {}
     , # For meta.position
       pos ? # position used in error messages and for meta.position
@@ -158,7 +160,7 @@ rec {
             mkdir -p $out/bin
 
             echo -n "$testScript" > $out/test-script
-            ${lib.optionalString (!skipLint) ''
+            ${lib.optionalString (!skipLint && !skipFormatter) ''
               ${python3Packages.black}/bin/black --check --diff $out/test-script
             ''}
 
