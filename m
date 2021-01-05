From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdu: 2.0.0 -> 2.1.0
Date: Tue, 05 Jan 2021 07:17:27 +0000
Message-ID: <108458.patch.fc2b28824a0e@nixpkgs.nixlore.dev>
In-Reply-To: <108458@nixpkgs.nixlore.dev>
References: <108458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108458/commits/fc2b28824a0e7ae858d6c737b84e4ae5a17d1f73
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dundee/gdu/releases/tag/v2.1.0
---
 pkgs/tools/system/gdu/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/gdu/default.nix b/pkgs/tools/system/gdu/default.nix
index 943d504f67a3..a0b417726447 100644
--- a/pkgs/tools/system/gdu/default.nix
+++ b/pkgs/tools/system/gdu/default.nix
@@ -5,17 +5,19 @@
 
 buildGoModule rec {
   pname = "gdu";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "dundee";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0239ppiilr8d43z9v27c9h7b5xkj2n9aacpf5a0h3rz4j0dkcwf7";
+    sha256 = "0gk36z8xzj7blwzs080fqsz76hn56c89xcsyil6n5cfkbyf85c6i";
   };
 
   vendorSha256 = "1jqbsda9bch3awdq816w4jybv7wz9mfflmvs5y2wsa2qnhn9nbyp";
 
+  buildFlagsArray = [ "-ldflags=-s -w -X main.AppVersion=${version}" ];
+
   meta = with stdenv.lib; {
     description = "Disk usage analyzer with console interface";
     longDescription = ''
