From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Expose linkers from glibc so that binaries can be run
Date: Sat, 02 Apr 2022 16:31:42 +0000
Message-ID: <166947.patch.9e863e82ace0@nixpkgs.nixlore.dev>
In-Reply-To: <166947@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947/commits/9e863e82ace0cb390cf7a9349a73bcf4886519ff
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/multi.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/glibc/multi.nix b/pkgs/development/libraries/glibc/multi.nix
index 466d178210eb..351ee68cd424 100644
--- a/pkgs/development/libraries/glibc/multi.nix
+++ b/pkgs/development/libraries/glibc/multi.nix
@@ -20,6 +20,11 @@ runCommand "${nameVersion.name}-multi-${nameVersion.version}"
     "clang" = ''
       ln -s '${glibc64.out}/lib' "$out/lib/x86_64-unknown-linux-gnu"
       ln -s '${glibc32.out}/lib' "$out/lib/i686-unknown-linux-gnu"
+      
+      # expose linkers  
+      mkdir $out/lib/32
+      ln -s ${glibc64.out}/lib/ld-linux* $out/lib
+      ln -s ${glibc32.out}/lib/ld-linux* $out/lib/32
     '';
   }.${variant} + ''
 
