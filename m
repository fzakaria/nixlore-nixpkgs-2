From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] julia: Make 'Pkg' prefer local packages by setting it "offline"
Date: Fri, 30 Dec 2022 17:02:16 +0000
Message-ID: <208379.patch.2fbc9d8b3cf4@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/2fbc9d8b3cf461389aac34da0ae58111e5a7481e
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/build-env.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/build-env.nix b/pkgs/development/compilers/julia/build-env.nix
index 36454e9f303c..53c83807767d 100644
--- a/pkgs/development/compilers/julia/build-env.nix
+++ b/pkgs/development/compilers/julia/build-env.nix
@@ -10,7 +10,7 @@ buildEnv {
 
     nativeBuildInputs = [ makeWrapper ];
 
-    pathsToLink = ["/share/julia" ];
+    pathsToLink = [ "/share/julia" ];
 
     # FONTCONFIG_FILE is needed to make Julia's fontconfig artifact
     # find the system fonts.
@@ -23,6 +23,7 @@ buildEnv {
       makeWrapper ${julia}/bin/julia $out/bin/julia \
         --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/upstream/packages:$out/share/julia/nixpkgs/packages" \
         --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia/upstream:$out/share/julia/nixpkgs" \
+        --set JULIA_PKG_OFFLINE true \
         --set FONTCONFIG_FILE "/etc/fonts/fonts.conf" \
         --set GDK_BACKEND "x11,*"
     '';
