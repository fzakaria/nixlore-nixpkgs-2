From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harmonia: mark as broken
Date: Wed, 15 Mar 2023 13:18:59 +0000
Message-ID: <221320.patch.482bbfd41d1a@nixpkgs.nixlore.dev>
In-Reply-To: <221320@nixpkgs.nixlore.dev>
References: <221320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221320/commits/482bbfd41d1a54f9d7b4a73756de699ca2e1abab
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/harmonia/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
index 93ed524c7b51..0c0db50b79cb 100644
--- a/pkgs/tools/package-management/harmonia/default.nix
+++ b/pkgs/tools/package-management/harmonia/default.nix
@@ -30,6 +30,13 @@ rustPlatform.buildRustPackage rec {
     nix
   ];
 
+  # not compatible with current nix version:
+  # $ harmonia
+  # The program must call nix::initNix() before calling any libstore library functions.
+  # [1]    148943 IOT instruction (core dumped)  ./result/bin/harmonia
+  # See https://github.com/nix-community/harmonia/ for a maintained fork
+  broken = true;
+
   meta = with lib; {
     description = "Nix binary cache";
     homepage = "https://github.com/helsinki-systems/harmonia";
