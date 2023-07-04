From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atomic-swap: ensure monero-cli is available
Date: Tue, 04 Jul 2023 23:46:47 +0000
Message-ID: <241574.patch.69a49e3ff135@nixpkgs.nixlore.dev>
In-Reply-To: <241574@nixpkgs.nixlore.dev>
References: <241574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241574/commits/69a49e3ff135c69137803fb7452de4560c60c5dd
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/atomic-swap/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/atomic-swap/default.nix b/pkgs/applications/blockchains/atomic-swap/default.nix
index dd0b3ef28802..6084a488d30f 100644
--- a/pkgs/applications/blockchains/atomic-swap/default.nix
+++ b/pkgs/applications/blockchains/atomic-swap/default.nix
@@ -1,5 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, nix-update-script }:
-
+{ lib, buildGoModule, fetchFromGitHub, nix-update-script, makeWrapper, monero-cli }:
 let
   pname = "atomic-swap";
   version = "0.4.1";
@@ -22,6 +21,12 @@ buildGoModule {
     "cmd/bootnode"
   ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/swapd --prefix PATH : ${lib.makeBinPath [ monero-cli ]}
+  '';
+
   # integration tests require network access
   doCheck = false;
 
@@ -30,7 +35,7 @@ buildGoModule {
   meta = with lib; {
     homepage = "https://github.com/AthanorLabs/atomic-swap";
     description = "ETH-XMR atomic swap implementation";
-    license = with licenses; [ gpl3Only ];
+    license = with licenses; [ lgpl3Only ];
     maintainers = with maintainers; [ happysalada ];
   };
 }
