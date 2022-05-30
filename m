From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] ksmoothdock: mark broken for x86_64
Date: Mon, 30 May 2022 20:42:00 +0000
Message-ID: <175520.patch.6e3a64b8c3e5@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/6e3a64b8c3e522edc9dece460ddb8a08e6f9d425
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ksmoothdock/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/ksmoothdock/default.nix b/pkgs/applications/misc/ksmoothdock/default.nix
index e5cb6f5816e3..6e3cabd622d3 100644
--- a/pkgs/applications/misc/ksmoothdock/default.nix
+++ b/pkgs/applications/misc/ksmoothdock/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , mkDerivation
 , fetchFromGitHub
 , fetchpatch
@@ -39,6 +40,7 @@ mkDerivation rec {
   cmakeDir = "../src";
 
   meta = with lib; {
+    broken = stdenv.isx86_64;
     description = "A cool desktop panel for KDE Plasma 5";
     license = licenses.mit;
     homepage = "https://dangvd.github.io/ksmoothdock/";
