From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scaleft: added passthru tests
Date: Thu, 10 Aug 2023 12:16:31 +0000
Message-ID: <248341.patch.37c9f1cafa54@nixpkgs.nixlore.dev>
In-Reply-To: <248341@nixpkgs.nixlore.dev>
References: <248341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248341/commits/37c9f1cafa54e6289ea6c49524c1dc6a633e254b
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/scaleft/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/scaleft/default.nix b/pkgs/applications/networking/scaleft/default.nix
index ca6ccb5561b5..d31d56702ace 100644
--- a/pkgs/applications/networking/scaleft/default.nix
+++ b/pkgs/applications/networking/scaleft/default.nix
@@ -31,6 +31,12 @@ stdenv.mkDerivation rec {
     patchShebangs $out
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = scaleft;
+    command = "sft -v";
+    version = "sft version ${version}";
+  };
+
   meta = with lib; {
     description = "ScaleFT provides Zero Trust software which you can use to secure your internal servers and services";
     homepage = "https://www.scaleft.com";
