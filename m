From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotop: split man output
Date: Thu, 29 Sep 2022 22:47:47 +0000
Message-ID: <193597.patch.991585e1512b@nixpkgs.nixlore.dev>
In-Reply-To: <193597@nixpkgs.nixlore.dev>
References: <193597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193597/commits/991585e1512b122d7f45c6a6bca379ceff071367
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gotop/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
index 577dc12463ae..a39e2788a570 100644
--- a/pkgs/tools/system/gotop/default.nix
+++ b/pkgs/tools/system/gotop/default.nix
@@ -10,6 +10,11 @@ buildGoModule rec {
   pname = "gotop";
   version = "4.2.0";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "xxxserxxx";
     repo = pname;
