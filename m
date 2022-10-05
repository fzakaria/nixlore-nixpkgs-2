From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] arangodb: disable "maintainer mode"
Date: Wed, 05 Oct 2022 23:46:45 +0000
Message-ID: <194670.patch.c3bfecd16146@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670/commits/c3bfecd161463fca58c8f7beb14eabd5d833c158
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 303a2fddd21d..a56da1932a3e 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -42,6 +42,9 @@ gcc10Stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
+    # disable "maintainer mode"
+    "-DUSE_MAINTAINER_MODE=OFF"
+
     # avoid using builder's /proc/cpuinfo
     "-DHAVE_SSE42=${if gcc10Stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
     "-DASM_OPTIMIZATIONS=${if gcc10Stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
