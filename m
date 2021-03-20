From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] !fixup add nixos tests to passthru.tests
Date: Sat, 20 Mar 2021 23:01:12 +0000
Message-ID: <117073.patch.19225b869015@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073/commits/19225b869015d37a14d7c6604a7ef89808d270eb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/irc/inspircd/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
index 6339ca67b939..f907e337ce6d 100644
--- a/pkgs/servers/irc/inspircd/default.nix
+++ b/pkgs/servers/irc/inspircd/default.nix
@@ -61,7 +61,7 @@ in
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
+, nixosTests
 , perl
 , pkg-config
 , libargon2
@@ -192,6 +192,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests = {
+    nixos-test = nixosTests.inspircd;
+  };
+
   meta = {
     description = "A modular C++ IRC server";
     license = [ lib.licenses.gpl2Only ]
