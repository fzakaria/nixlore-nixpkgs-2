From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Override clang not to lose its extra attributes when wrapping CC
Date: Sat, 02 Apr 2022 16:31:40 +0000
Message-ID: <166947.patch.13f3ad67e26d@nixpkgs.nixlore.dev>
In-Reply-To: <166947@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947/commits/13f3ad67e26d1354711b44126cf5b5230b6aff08
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65fac823e689..92ceb70ddbc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12222,6 +12222,7 @@ with pkgs;
           inherit libc;
         };
       in
+        if cc.isGNU then
         lowPrio (wrapCCWith {
           inherit libc gccForLibs;
 
@@ -12242,7 +12243,11 @@ with pkgs;
           extraBuildCommands = ''
             echo "dontMoveLib64=1" >> $out/nix-support/setup-hook
           '';
-        });
+        }) else
+        cc.override {
+          inherit libc gccForLibs;
+          bintools = bintoolsMulti;
+        };
 
 
   gcc_multi = wrapCCMulti gcc;
