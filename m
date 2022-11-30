From: "Alexandre Acebedo" <alexandre@acebedo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
Date: Wed, 30 Nov 2022 20:13:21 +0000
Message-ID: <203796.patch.6fbbc8ac1d68@nixpkgs.nixlore.dev>
In-Reply-To: <203796@nixpkgs.nixlore.dev>
References: <203796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203796/commits/6fbbc8ac1d68830c80c8b93753d094dfe51db13d
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../networking/instant-messengers/teams-for-linux/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
index 571346b8a300..4e4e7b44a97a 100644
--- a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
@@ -15,7 +15,7 @@ appimageTools.wrapType2 rec {
   inherit pname version src;
 
   extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
-    ++ [ pkgs.libdrm pkgs.pipewire ];
+    ++ with pkgs; [ libdrm pipewire ];
 
   extraInstallCommands = ''
     mv $out/bin/{${pname}-${version},${pname}}
