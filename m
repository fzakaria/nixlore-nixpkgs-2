From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roon-server: explicitly set dontConfigure/Build
Date: Mon, 27 Dec 2021 18:26:11 +0000
Message-ID: <152360.patch.f9632ed00c81@nixpkgs.nixlore.dev>
In-Reply-To: <152360@nixpkgs.nixlore.dev>
References: <152360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152360/commits/f9632ed00c818f938838be9cfe9cf71fb76ee15a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 795469df589a3e1a595f556c8e817ce158922bd7)
---
 pkgs/servers/roon-server/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
index c39ac2d39cb4..e62f0a9dfd95 100644
--- a/pkgs/servers/roon-server/default.nix
+++ b/pkgs/servers/roon-server/default.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
       sha256 = "sha256-Td3iRYGmTg8Vx9c4e4ugIIbAqhDFPax9vR2BsCIQCZA=";
     };
 
+  dontConfigure = true;
+  dontBuild = true;
+
   buildInputs = [
     alsa-lib
     freetype
