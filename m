From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] reformat `rev` and `ldflags`
Date: Fri, 09 Sep 2022 09:45:11 +0000
Message-ID: <190467.patch.8445a54f9c15@nixpkgs.nixlore.dev>
In-Reply-To: <190467@nixpkgs.nixlore.dev>
References: <190467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190467/commits/8445a54f9c155dc170f47644c15b9b64ba771f0a
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/octosql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
index f6b77d8d581d..efcd25186950 100644
--- a/pkgs/tools/misc/octosql/default.nix
+++ b/pkgs/tools/misc/octosql/default.nix
@@ -12,13 +12,13 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner  = "cube2222";
     repo   = pname;
-    rev    = "v" + version;
+    rev    = "v${version}";
     sha256 = "sha256-Y6kKYW79415nCJkcIKQjcBQiFZrRCJ8If65lV9wmNFA=";
   };
 
   vendorSha256 = "sha256-ukNjLk1tTdw0bwXaYAEDuHfzxHuAX1xyqRqC6wmW/H4=";
 
-  ldflags = [ "-s" "-w" "-X" "github.com/cube2222/octosql/cmd.VERSION=${version}" ];
+  ldflags = [ "-s" "-w" "-X github.com/cube2222/octosql/cmd.VERSION=${version}" ];
 
   postInstall = ''
     rm -v $out/bin/tester
