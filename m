From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] profetch: update code alignment
Date: Thu, 12 Aug 2021 11:36:16 +0000
Message-ID: <133616.patch.2bd7a492ba04@nixpkgs.nixlore.dev>
In-Reply-To: <133616@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616/commits/2bd7a492ba04fa3fa1e0bf278d2468253b1a6c7b
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/tools/misc/profetch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
index 2f645cd80dac..846ee7451bd3 100644
--- a/pkgs/tools/misc/profetch/default.nix
+++ b/pkgs/tools/misc/profetch/default.nix
@@ -18,9 +18,11 @@ stdenv.mkDerivation rec {
     gplc profetch.pl --no-top-level            \
                      --no-debugger --no-fd-lib \
                      --no-fd-lib-warn --min-size -o profetch
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     install -Dm755 -t $out/bin profetch
   '';
 
