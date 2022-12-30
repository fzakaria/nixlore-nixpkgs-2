From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] julia: Make Julia's fontonfig find system files
Date: Fri, 30 Dec 2022 17:02:12 +0000
Message-ID: <208379.patch.c47be7836a64@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/c47be7836a645f38c85c5e76edf5a66451b523c4
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/build-env.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/build-env.nix b/pkgs/development/compilers/julia/build-env.nix
index 99200931c7ca..be2b7c59f7a0 100644
--- a/pkgs/development/compilers/julia/build-env.nix
+++ b/pkgs/development/compilers/julia/build-env.nix
@@ -13,12 +13,20 @@ buildEnv {
 
     pathsToLink = ["/share/julia" ];
 
+    # FONTCONFIG_FILE is needed to make Julia's fontconfig artifact
+    # find the system fonts.
+    #
+    # On Wayland, without setting GDK_BACKEND to X11, we get
+    # "Gdk-CRITICAL" messages.  We may remove it in the future. The
+    # '*' means that if X11 is not available, it will try other
+    # backends.
     postBuild = ''
       makeWrapper ${julia}/bin/julia $out/bin/julia \
         --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
-        --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia"
+        --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia" \
+        --set FONTCONFIG_FILE "/etc/fonts/fonts.conf" \
+        --set GDK_BACKEND "x11,*"
     '';
 
     passthru = { inherit julia; };
 }
-
