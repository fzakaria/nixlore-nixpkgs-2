From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] security-wordlists / wfuzz: move wordlists output into wfuzz
Date: Mon, 23 Nov 2020 22:26:32 +0000
Message-ID: <104712.patch.d5344b3ff263@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712/commits/d5344b3ff263b2c64d43a0de95908fc7230adb46
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wfuzz/default.nix          |  7 ++++++
 pkgs/tools/security/wordlists/wfuzz.nix       | 22 +------------------
 2 files changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index f42df0054952..19b5b3900a47 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage rec {
   pname = "wfuzz";
   version = "3.1.0";
 
+  outputs = [ "out" "wordlists" ];
+
   src = fetchFromGitHub {
     owner = "xmendez";
     repo = pname;
@@ -55,6 +57,11 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "tests/test_{moduleman,filterintro,reqresp,api,clparser}.py" ];
   pythonImportsCheck = [ "wfuzz" ];
 
+  postInstall = ''
+    mkdir -p $wordlists/share
+    cp -R -T "$src/wordlist" "$wordlists/share/wfuzz"
+  '';
+
   meta = with lib; {
     description = "Web content fuzzer to facilitate web applications assessments";
     longDescription = ''
diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
index 6f40cabd7151..c57c9c8598da 100644
--- a/pkgs/tools/security/wordlists/wfuzz.nix
+++ b/pkgs/tools/security/wordlists/wfuzz.nix
@@ -1,21 +1 @@
-{ lib
-, stdenv
-, wfuzz
-}:
-
-stdenv.mkDerivation {
-  pname = "wfuzz";
-  inherit (wfuzz) version;
-
-  src = wfuzz.src + "/wordlist";
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp -R "$src/" "$out/share/wfuzz"
-  '';
-
-  meta = with lib; {
-    inherit (wfuzz.meta) license homepage;
-    maintainers = with maintainers; [ pamplemousse ];
-  };
-}
+{ wfuzz }: wfuzz.wordlists
