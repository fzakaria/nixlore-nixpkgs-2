From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcpdump: Filter Darwin from supported platforms
Date: Sat, 12 Mar 2022 18:53:17 +0000
Message-ID: <163888.patch.17079f51a3c0@nixpkgs.nixlore.dev>
In-Reply-To: <163888@nixpkgs.nixlore.dev>
References: <163888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163888/commits/17079f51a3c0a1a3c1b345565dd3a2be0e459cca
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is not supported by this package. There is a `tcpdump` included
with the system though. So maybe in principle it's possible to build for
Darwin.
---
 pkgs/tools/networking/tcpdump/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
index 6726e5b751ab..d11462e13ee6 100644
--- a/pkgs/tools/networking/tcpdump/default.nix
+++ b/pkgs/tools/networking/tcpdump/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.tcpdump.org/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ globin ];
-    platforms = platforms.unix;
+    platforms = with platforms; filter (p: ! elem p darwin) unix;
   };
 }
