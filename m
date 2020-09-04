From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intltool: add perl to propagatedBuildInputs
Date: Fri, 04 Sep 2020 06:47:09 +0000
Message-ID: <97086.patch.df55a4aa20c8@nixpkgs.nixlore.dev>
In-Reply-To: <97086@nixpkgs.nixlore.dev>
References: <97086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97086/commits/df55a4aa20c813625bd9bbf46ffb7d77dd089bba
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/intltool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/intltool/default.nix b/pkgs/development/tools/misc/intltool/default.nix
index 2f6aa0ef523e..20f880938c66 100644
--- a/pkgs/development/tools/misc/intltool/default.nix
+++ b/pkgs/development/tools/misc/intltool/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   })];
 
   nativeBuildInputs = with perlPackages; [ perl XMLParser ];
-  propagatedBuildInputs = [ gettext ];
+  propagatedBuildInputs = [ gettext ] ++ (with perlPackages; [ perl XMLParser ]);
 
   postInstall = stdenv.lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     for f in $out/bin/*; do
