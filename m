From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/49] Set strictDeps = true in makeGoldenTest
Date: Wed, 26 May 2021 23:50:33 +0000
Message-ID: <124556.patch.7cca19a46a18@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/7cca19a46a1803320df1a8d43ca669dcf9e87e84
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/test/make-binary-wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index 0b9f7e5abea2..c30d430d3aba 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -4,6 +4,7 @@ let
   makeGoldenTest = { name, filename }: stdenv.mkDerivation {
     name = name;
     dontUnpack = true;
+    strictDeps = true;
     buildInputs = [ makeBinaryWrapper ];
     phases = [ "installPhase" ];
     installPhase = ''
