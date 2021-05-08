From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing-python.nix: Disable formatting, but keep black checks
Date: Sat, 08 May 2021 14:48:53 +0000
Message-ID: <122199.patch.19468743f65d@nixpkgs.nixlore.dev>
In-Reply-To: <122199@nixpkgs.nixlore.dev>
References: <122199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122199/commits/19468743f65da0f414f90c4c8848eb75cdee1a32
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing-python.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 6497b897eafd..050dd1e48adc 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -148,6 +148,7 @@ rec {
           {
             buildInputs = [ makeWrapper ];
             testScript = testScript';
+            passAsFile = ["testScript"];
             preferLocalBuild = true;
             testName = name;
             passthru = passthru // {
@@ -157,7 +158,7 @@ rec {
           ''
             mkdir -p $out/bin
 
-            echo -n "$testScript" > $out/test-script
+            (echo "# fmt: off"; cat $testScriptPath) > $out/test-script
             ${lib.optionalString (!skipLint) ''
               ${python3Packages.black}/bin/black --check --diff $out/test-script
             ''}
