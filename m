From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cataclysm-dda: enable tests
Date: Thu, 02 Mar 2023 23:27:03 +0000
Message-ID: <219260.patch.087432247568@nixpkgs.nixlore.dev>
In-Reply-To: <219260@nixpkgs.nixlore.dev>
References: <219260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219260/commits/0874322475681f06b5d2e0b3cf8404a89de405a5
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the Cataclysm: DDA makefile specifies RUNTESTS=1 by default, this
does not actually run the tests, but just builds them. The `check` make
target runs them.
---
 pkgs/games/cataclysm-dda/common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index 41579b527105..2a2811baee93 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -56,6 +56,12 @@ stdenv.mkDerivation {
     "OSX_MIN=${stdenv.targetPlatform.darwinMinVersion}"
   ];
 
+  doCheck = true;
+  # tests all use the same user profile dir
+  enableParallelChecking = false;
+  # tests fail with default locale
+  LC_ALL = "C.UTF-8";
+
   postInstall = optionalString tiles
   ( if !stdenv.isDarwin
     then patchDesktopFile
