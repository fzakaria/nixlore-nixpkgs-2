From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitcoin: remove hardeningDisable for aarch64-darwin
Date: Fri, 25 Nov 2022 11:25:00 +0000
Message-ID: <202832.patch.67ff3d8ae958@nixpkgs.nixlore.dev>
In-Reply-To: <202832@nixpkgs.nixlore.dev>
References: <202832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202832/commits/67ff3d8ae958c16cb61313772b624672c808811f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not required since dade32b409ebb1ada3ca0f6f32b8aefd1260d42f

(cherry picked from commit 610183429cfd276c3de45b9720735a52d5df8882)
---
 pkgs/applications/blockchains/bitcoin/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 04695b724511..4f0e8215f5e6 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -72,10 +72,6 @@ stdenv.mkDerivation rec {
     "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
   ];
 
-  # fix "Killed: 9  test/test_bitcoin"
-  # https://github.com/NixOS/nixpkgs/issues/179474
-  hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "fortify" "stackprotector" ];
-
   checkInputs = [ python3 ];
 
   doCheck = true;
