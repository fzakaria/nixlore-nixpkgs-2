From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] profetch: add preBuild hook
Date: Thu, 12 Aug 2021 11:36:19 +0000
Message-ID: <133616.patch.e67b99da608e@nixpkgs.nixlore.dev>
In-Reply-To: <133616@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616/commits/e67b99da608ecb72fcc046867d7338e1b30a5d3d
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/tools/misc/profetch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
index 6c0e5359649a..cbce3f821b4c 100644
--- a/pkgs/tools/misc/profetch/default.nix
+++ b/pkgs/tools/misc/profetch/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gprolog ];
 
   buildPhase = ''
+    runHook preBuild
       gplc profetch.pl --no-top-level --no-debugger    \
                        --no-fd-lib    --no-fd-lib-warn \
                        --min-size -o profetch
