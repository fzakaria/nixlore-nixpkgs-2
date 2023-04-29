From: "Philipp Middendorf" <pmidden@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-rbw: add previously implicit dependency to rbw
Date: Sat, 29 Apr 2023 09:00:16 +0000
Message-ID: <228877.patch.75ed5ecfd655@nixpkgs.nixlore.dev>
In-Reply-To: <228877@nixpkgs.nixlore.dev>
References: <228877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228877/commits/75ed5ecfd6558f4eb8fd097defbf4e1b623270e9
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-rbw/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
index d6e820e06fc0..02bae9322907 100644
--- a/pkgs/applications/misc/rofi-rbw/default.nix
+++ b/pkgs/applications/misc/rofi-rbw/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonApplication, fetchFromGitHub, configargparse, setuptools, poetry-core }:
+{ lib, buildPythonApplication, fetchFromGitHub, configargparse, setuptools, poetry-core, rbw }:
 
 buildPythonApplication rec {
   pname = "rofi-rbw";
@@ -21,6 +21,10 @@ buildPythonApplication rec {
 
   pythonImportsCheck = [ "rofi_rbw" ];
 
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ rbw ]})
+  '';
+
   meta = with lib; {
     description = "Rofi frontend for Bitwarden";
     homepage = "https://github.com/fdw/rofi-rbw";
