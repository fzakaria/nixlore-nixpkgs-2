From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.sqlite3: simplify build flags
Date: Sun, 11 Sep 2022 23:31:12 +0000
Message-ID: <190859.patch.5f4bfbbe11d5@nixpkgs.nixlore.dev>
In-Reply-To: <190859@nixpkgs.nixlore.dev>
References: <190859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190859/commits/5f4bfbbe11d5042071b41b9fc361daf24366682c
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index c266319fa345..14d6cb3a9687 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -641,11 +641,10 @@ in
 
   sqlite3 = attrs: if lib.versionAtLeast attrs.version "1.5.0"
   then {
-    nativeBuildInputs = [ pkg-config sqlite.dev ];
-    buildInputs = [ sqlite.out ];
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ sqlite ];
     buildFlags = [
       "--enable-system-libraries"
-      "--with-pkg-config=${pkg-config}/bin/pkg-config"
     ];
   }
   else {
