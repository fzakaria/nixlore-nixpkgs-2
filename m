From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zrepl: set release version on build
Date: Sun, 26 Jun 2022 11:55:26 +0000
Message-ID: <179183.patch.6c5f014da715@nixpkgs.nixlore.dev>
In-Reply-To: <179183@nixpkgs.nixlore.dev>
References: <179183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179183/commits/6c5f014da715f06af0e96dbe8013161126ff8397
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/zrepl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/backup/zrepl/default.nix b/pkgs/tools/backup/zrepl/default.nix
index 0bbc7267af80..e70947043194 100644
--- a/pkgs/tools/backup/zrepl/default.nix
+++ b/pkgs/tools/backup/zrepl/default.nix
@@ -24,6 +24,8 @@ buildGoModule rec {
     makeWrapper
   ];
 
+  ldflags = [ "-X github.com/zrepl/zrepl/version.zreplVersion=${version}" ];
+
   postInstall = ''
     mkdir -p $out/lib/systemd/system
     substitute dist/systemd/zrepl.service $out/lib/systemd/system/zrepl.service \
