From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nitter: add test to passthru.tests
Date: Sun, 08 Aug 2021 08:32:23 +0000
Message-ID: <133098.patch.88b7302b9019@nixpkgs.nixlore.dev>
In-Reply-To: <133098@nixpkgs.nixlore.dev>
References: <133098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133098/commits/88b7302b9019a1ef08224961a862e9b6547b3b91
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nitter/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
index 47352edf48d3..b5137c92b450 100644
--- a/pkgs/servers/nitter/default.nix
+++ b/pkgs/servers/nitter/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, nixosTests
 , fetchFromGitHub
 , nim
 , libsass
@@ -120,6 +121,10 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) nitter;
+  };
+
   meta = with lib; {
     description = "Alternative Twitter front-end";
     homepage = "https://github.com/zedeus/nitter";
