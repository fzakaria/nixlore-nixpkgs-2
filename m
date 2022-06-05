From: "Julio Borja Barra" <juboba@genial.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phrase-cli: 2.4.4 -> 2.4.12
Date: Sun, 05 Jun 2022 10:00:57 +0000
Message-ID: <176355.patch.2a30794cb063@nixpkgs.nixlore.dev>
In-Reply-To: <176355@nixpkgs.nixlore.dev>
References: <176355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176355/commits/2a30794cb0632824b6ea95ecb3be6e61f8b645fa
X-GitHub-Login: juboba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/phrase-cli/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/phrase-cli/default.nix b/pkgs/tools/misc/phrase-cli/default.nix
index a4e2819cea4b..36749fcedfac 100644
--- a/pkgs/tools/misc/phrase-cli/default.nix
+++ b/pkgs/tools/misc/phrase-cli/default.nix
@@ -2,16 +2,18 @@
 
 buildGoModule rec {
   pname = "phrase-cli";
-  version = "2.4.10";
+  version = "2.4.12";
 
   src = fetchFromGitHub {
     owner = "phrase";
     repo = "phrase-cli";
     rev = version;
-    sha256 = "sha256-dI11Y2sykEw1qsIpNJmzjyGbKcBw8rSx7etu7yE9peQ=";
+    sha256 = "sha256-+/hs6v3ereja2NtGApVBA3rTib5gAiGndbDg+FybWco=";
   };
 
-  vendorSha256 = "sha256-er8zQW1HT+xIi9l2AtI+LK2ijHUdBOyIYNzCsVx0a+Q=";
+  vendorSha256 = "sha256-Pt+F2ICuOQZBjMccK1qq/ueGOvnjDmAM5YLRINk2u/g=";
+
+  ldflags = [ "-X=github.com/phrase/phrase-cli/cmd.PHRASE_CLIENT_VERSION=${version}" ];
 
   postInstall = ''
     ln -s $out/bin/phrase-cli $out/bin/phrase
