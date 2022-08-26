From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] make-bootstrap-tools.nix: bootstrapTools: explanatory comment
Date: Fri, 26 Aug 2022 00:04:55 +0000
Message-ID: <188337.patch.abf36a270925@nixpkgs.nixlore.dev>
In-Reply-To: <188337@nixpkgs.nixlore.dev>
References: <188337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188337/commits/abf36a270925a8cd562dd8ec10afbe1a54079a92
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 4cad6a36eb40..9e090976eb50 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -229,6 +229,9 @@ in with pkgs; rec {
     bootstrapTools = runCommand "bootstrap-tools.tar.xz" {} "cp ${build}/on-server/bootstrap-tools.tar.xz $out";
   };
 
+  # Unpack the bootstrapFiles tarball using the bootstrapFiles' own
+  # busybox binary.  This will fail unless the buildPlatform is
+  # capable of executing hostPlatform binaries.
   bootstrapTools =
     import ({
       glibc = ./bootstrap-tools;
