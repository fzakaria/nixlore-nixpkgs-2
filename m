From: "hdhog" <hdhog@hdhog.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] git-chglog: 0.9.1 -> 0.14.2
Date: Sat, 07 Aug 2021 12:11:29 +0000
Message-ID: <133012.patch.486b0494027a@nixpkgs.nixlore.dev>
In-Reply-To: <133012@nixpkgs.nixlore.dev>
References: <133012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133012/commits/486b0494027a330f225e15931e308e9ba37a41bc
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-chglog/default.nix      | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix b/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
index 05d5dfe96056..c4cf2395f689 100644
--- a/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
@@ -1,18 +1,27 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, fetchFromGitHub, buildGoModule }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "git-chglog";
-  version = "0.9.1";
-
-  goPackagePath = "github.com/git-chglog/git-chglog";
+  version = "0.14.2";
 
   src = fetchFromGitHub {
     owner = "git-chglog";
     repo = "git-chglog";
-    rev = version;
-    sha256 = "08x7w1jlvxxvwnz6pvkjmfd3nqayd8n15r9jbqi2amrp31z0gq0p";
+    rev = "v${version}";
+    sha256 = "124bqywkj37gv61fswgrg528bf3rjqms1664x22lkn0sqh22zyv1";
   };
 
+  vendorSha256 = "09zjypmcc3ra7sw81q1pbbrlpxxp4k00p1cfkrrih8wvb25z89h5";
+
+  buildPhase = ''
+    VERSION=${version} make build
+  '';
+
+  installPhase = ''
+    install -Dm0755 git-chglog $out/bin/git-chglog
+    ./git-chglog --version
+  '';
+
   meta = with lib; {
     description = "CHANGELOG generator implemented in Go (Golang)";
     license = licenses.mit;
