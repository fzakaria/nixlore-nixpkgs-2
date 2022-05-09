From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: Correctly set target platform when configuring
Date: Mon, 09 May 2022 07:45:00 +0000
Message-ID: <172144.patch.4317c93104b4@nixpkgs.nixlore.dev>
In-Reply-To: <172144@nixpkgs.nixlore.dev>
References: <172144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172144/commits/4317c93104b4473d2482766fe867f646752dd499
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-standard configure script did not detect it, and we have to
supply this argument.

This closes #113742
---
 pkgs/tools/security/rhash/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
index e82052d961b8..e071f460b1aa 100644
--- a/pkgs/tools/security/rhash/default.nix
+++ b/pkgs/tools/security/rhash/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--ar=${stdenv.cc.targetPrefix}ar"
+    "--target=${stdenv.hostPlatform.config}"
     (lib.enableFeature enableStatic "static")
     (lib.enableFeature enableStatic "lib-static")
   ];
