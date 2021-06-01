From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/delve/default.nix
Date: Tue, 01 Jun 2021 06:10:09 +0000
Message-ID: <125164.patch.c5a8c128665f@nixpkgs.nixlore.dev>
In-Reply-To: <125164@nixpkgs.nixlore.dev>
References: <125164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125164/commits/c5a8c128665f53d41564ebf8f715c3676b9fcecc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
(cherry picked from commit c9927ba895f17ae58dfe8dc736a9ba8508e623ee)
---
 pkgs/development/tools/delve/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index 2d2eecd54122..9a0d19840e46 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -21,7 +21,7 @@ buildGoPackage rec {
   postInstall = ''
     # fortify source breaks build since delve compiles with -O0
     wrapProgram $out/bin/dlv \
-      --set "disableHardening" fortify
+      --prefix disableHardening " " fortify
   '';
 
   meta = with lib; {
