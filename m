From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deploy-rs: Set mainProgram meta attribute
Date: Tue, 22 Aug 2023 18:53:13 +0000
Message-ID: <250811.patch.078f5caffc04@nixpkgs.nixlore.dev>
In-Reply-To: <250811@nixpkgs.nixlore.dev>
References: <250811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250811/commits/078f5caffc04d1b635a87dda0cfc37bfd654d64b
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to run `deploy-rs` using `nix run nixpkgs#deploy-rs`
---
 pkgs/tools/package-management/deploy-rs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/deploy-rs/default.nix b/pkgs/tools/package-management/deploy-rs/default.nix
index 86c0963db1788..fbb8a644e35b1 100644
--- a/pkgs/tools/package-management/deploy-rs/default.nix
+++ b/pkgs/tools/package-management/deploy-rs/default.nix
@@ -29,5 +29,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/serokell/deploy-rs";
     license = licenses.mpl20;
     maintainers = with maintainers; [ teutat3s ];
+    mainProgram = "deploy";
   };
 }
