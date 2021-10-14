From: "John Shaffer" <jshaffer2112@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add preInstall and postInstall hooks
Date: Thu, 14 Oct 2021 00:22:31 +0000
Message-ID: <141588.patch.9d72e7c74f60@nixpkgs.nixlore.dev>
In-Reply-To: <141588@nixpkgs.nixlore.dev>
References: <141588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141588/commits/9d72e7c74f60b5e0aa426e5c46916704205f6aad
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/carve/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/carve/default.nix b/pkgs/development/tools/carve/default.nix
index b569dd70a4bd..e0835c0bec8d 100644
--- a/pkgs/development/tools/carve/default.nix
+++ b/pkgs/development/tools/carve/default.nix
@@ -37,8 +37,12 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp carve $out/bin/carve
+
+    runHook postInstall
   '';
 
   meta = with lib; {
