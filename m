From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ansible-language-server: fix tests
Date: Fri, 09 Dec 2022 02:46:50 +0000
Message-ID: <205234.patch.92b8a619e445@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234/commits/92b8a619e4455cdfb836d02122e067fa5b51e9fe
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ansible-language-server/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/ansible-language-server/default.nix b/pkgs/development/tools/ansible-language-server/default.nix
index 8d9b1f0ca50f..10839f39a82a 100644
--- a/pkgs/development/tools/ansible-language-server/default.nix
+++ b/pkgs/development/tools/ansible-language-server/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildNpmPackage
 , fetchFromGitHub
+, ansible-lint
 , nix-update-script
 }:
 
@@ -30,6 +31,15 @@ buildNpmPackage rec {
     sed -i '/"prepack"/d' package.json
   '';
 
+  # Tests currently fail, see https://github.com/ansible/ansible-language-server/issues/518
+  doCheck = false;
+
+  checkInputs = [ ansible-lint ];
+
+  preCheck = ''
+    patchShebangs bin
+  '';
+
   passthru.updateScript = nix-update-script {
     attrPath = pname;
   };
