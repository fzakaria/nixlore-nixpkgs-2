From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] stdenv: disable libidn2+libunistring hack if external bootstrap
Date: Wed, 01 Feb 2023 08:11:58 +0000
Message-ID: <213931.patch.250c9e5a6feb@nixpkgs.nixlore.dev>
In-Reply-To: <213931@nixpkgs.nixlore.dev>
References: <213931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213931/commits/250c9e5a6feb18b58755b24d4f2684afde690e53
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index c6eb7116dc57..e1de4d768b9d 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -403,6 +403,7 @@ in
         perl gnum4 bison;
       dejagnu = super.dejagnu.overrideAttrs (a: { doCheck = false; } );
 
+    } // lib.optionalAttrs (!enableGccExternalBootstrapForStdenv) {
       # We need libidn2 and its dependency libunistring as glibc dependency.
       # To avoid the cycle, we build against bootstrap libc, nuke references,
       # and use the result as input for our final glibc.  We also pass this pair
@@ -422,6 +423,7 @@ in
             "$out"/lib/lib*.so.*.*
         '';
       });
+    } // {
 
       # This also contains the full, dynamically linked, final Glibc.
       binutils = prevStage.binutils.override {
