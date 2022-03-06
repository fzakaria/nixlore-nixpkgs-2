From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <s@muel.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gimp-with-plugins: add meta.mainProgram
Date: Sun, 06 Mar 2022 17:45:34 +0000
Message-ID: <163040.patch.45a97a723eec@nixpkgs.nixlore.dev>
In-Reply-To: <163040@nixpkgs.nixlore.dev>
References: <163040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163040/commits/45a97a723eec58dea43aff7c381775928c25bb61
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 1 +
 pkgs/applications/graphics/gimp/wrapper.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 9a91e5f8c6e9..55c95c95cf73 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -180,5 +180,6 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ jtojnar ];
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
+    mainProgram = "gimp";
   };
 }
diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
index 679e9136c44a..353990ca3a95 100644
--- a/pkgs/applications/graphics/gimp/wrapper.nix
+++ b/pkgs/applications/graphics/gimp/wrapper.nix
@@ -26,4 +26,6 @@ in symlinkJoin {
       ln -sf "$each-${versionBranch}" $out/bin/$each
     done
   '';
+
+  inherit (gimp) meta;
 }
