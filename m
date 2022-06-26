From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zrepl: add strip flags
Date: Sun, 26 Jun 2022 11:55:27 +0000
Message-ID: <179183.patch.c1d137b2820c@nixpkgs.nixlore.dev>
In-Reply-To: <179183@nixpkgs.nixlore.dev>
References: <179183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179183/commits/c1d137b2820c1eab1c41ac4fb2c0220da5279600
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/zrepl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/zrepl/default.nix b/pkgs/tools/backup/zrepl/default.nix
index e70947043194..74d74b794760 100644
--- a/pkgs/tools/backup/zrepl/default.nix
+++ b/pkgs/tools/backup/zrepl/default.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
     makeWrapper
   ];
 
-  ldflags = [ "-X github.com/zrepl/zrepl/version.zreplVersion=${version}" ];
+  ldflags = [ "-s" "-w" "-X github.com/zrepl/zrepl/version.zreplVersion=${version}" ];
 
   postInstall = ''
     mkdir -p $out/lib/systemd/system
