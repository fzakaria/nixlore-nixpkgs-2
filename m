From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] guestfs-tools: patch less shebangs
Date: Mon, 10 Oct 2022 21:07:25 +0000
Message-ID: <195417.patch.fd7f6be00396@nixpkgs.nixlore.dev>
In-Reply-To: <195417@nixpkgs.nixlore.dev>
References: <195417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195417/commits/fd7f6be003960f6c0b624cd553d6802a0df716da
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/guestfs-tools/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
index 55c695d8dfd7..d564cae9afd5 100644
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ b/pkgs/tools/virtualization/guestfs-tools/default.nix
@@ -66,16 +66,16 @@ stdenv.mkDerivation rec {
     xz
   ];
 
+  preConfigure = ''
+    patchShebangs ocaml-dep.sh.in ocaml-link.sh.in run.in
+  '';
+
   makeFlags = [
     "LIBGUESTFS_PATH=${libguestfs-with-appliance}/lib/guestfs"
   ];
 
   enableParallelBuilding = true;
 
-  preBuild = ''
-    patchShebangs .
-  '';
-
   postInstall = ''
     wrapProgram $out/bin/virt-win-reg \
       --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs-with-appliance ]}
