From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deploy-rs: Set mainProgram meta attribute
Date: Sun, 17 Sep 2023 15:43:57 +0000
Message-ID: <255702.patch.d167f9ccce2f@nixpkgs.nixlore.dev>
In-Reply-To: <255702@nixpkgs.nixlore.dev>
References: <255702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255702/commits/d167f9ccce2fba8e33bf8fb14ab0539aaad8b5d7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to run `deploy-rs` using `nix run nixpkgs#deploy-rs`

(cherry picked from commit 078f5caffc04d1b635a87dda0cfc37bfd654d64b)
---
 pkgs/tools/package-management/deploy-rs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/deploy-rs/default.nix b/pkgs/tools/package-management/deploy-rs/default.nix
index 86c0963db178..fbb8a644e35b 100644
--- a/pkgs/tools/package-management/deploy-rs/default.nix
+++ b/pkgs/tools/package-management/deploy-rs/default.nix
@@ -29,5 +29,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/serokell/deploy-rs";
     license = licenses.mpl20;
     maintainers = with maintainers; [ teutat3s ];
+    mainProgram = "deploy";
   };
 }
