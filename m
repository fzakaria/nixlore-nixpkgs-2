From: "Emmanouil Kampitakis" <info+git@kampitakis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alps: strip binary, add madonius as maintainer
Date: Thu, 07 Jul 2022 22:23:44 +0000
Message-ID: <180598.patch.3ae83c60f4fc@nixpkgs.nixlore.dev>
In-Reply-To: <180598@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598/commits/3ae83c60f4fc30f3447ea700bc1983a6b01d2412
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/alps/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
index 2a98b9717085..a2f69473fbaa 100644
--- a/pkgs/servers/alps/default.nix
+++ b/pkgs/servers/alps/default.nix
@@ -14,6 +14,8 @@ buildGoModule rec {
   vendorSha256 = "sha256-cpY+lYM/nAX3nUaFknrRAavxDk8UDzJkoqFjJ1/KWeg=";
 
   ldflags = [
+    "-s"
+    "-w"
     "-X main.themesPath=${placeholder "out"}/share/alps/themes"
     "-X git.sr.ht/~migadu/alps.PluginDir=${placeholder "out"}/share/alps/plugins"
   ];
@@ -33,6 +35,6 @@ buildGoModule rec {
     description = "A simple and extensible webmail.";
     homepage = "https://git.sr.ht/~migadu/alps";
     license = licenses.mit;
-    maintainers = with maintainers; [ gordias booklearner ];
+    maintainers = with maintainers; [ gordias booklearner madonius ];
   };
 }
