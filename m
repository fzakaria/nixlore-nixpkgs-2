From: "Alexandre Acebedo" <alexandre.acebedo@qorvo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! teams-for-linux: init at 1.0.45
Date: Wed, 30 Nov 2022 20:13:23 +0000
Message-ID: <203796.patch.913ca72e58d6@nixpkgs.nixlore.dev>
In-Reply-To: <203796@nixpkgs.nixlore.dev>
References: <203796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203796/commits/913ca72e58d6d176b9813e190d618b2c7910552d
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teams-for-linux/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
index f6c29361f765..3e129e6aa6d5 100644
--- a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
@@ -15,7 +15,7 @@ appimageTools.wrapType2 rec {
   inherit pname version src;
 
   extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
-    ++ with pkgs; [ libdrm pipewire ];
+    ++ (with pkgs; [ libdrm pipewire libappindicator ]);
 
   extraInstallCommands = ''
     mv $out/bin/{${pname}-${version},${pname}}
