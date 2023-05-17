From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpr: make curl a propagated build input
Date: Wed, 17 May 2023 08:28:53 +0000
Message-ID: <232380.patch.4b8a03fdfbce@nixpkgs.nixlore.dev>
In-Reply-To: <232380@nixpkgs.nixlore.dev>
References: <232380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232380/commits/4b8a03fdfbce2b0d08f20f52e83df7330871a3a9
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the libcpr library then built executable sometimes need to
be linked directly with curl, so make it available.
---
 pkgs/development/libraries/libcpr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcpr/default.nix b/pkgs/development/libraries/libcpr/default.nix
index 2d590c755fe4..f0cc84030164 100644
--- a/pkgs/development/libraries/libcpr/default.nix
+++ b/pkgs/development/libraries/libcpr/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ curl ];
+  propagatedBuildInputs = [ curl ];
 
   cmakeFlags = [
     "-DCPR_USE_SYSTEM_CURL=ON"
