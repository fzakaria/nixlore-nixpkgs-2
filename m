From: "Michael Raitza" <michael.raitza@tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openafs: Fix configure option; Add tools
Date: Wed, 08 Mar 2023 17:32:57 +0000
Message-ID: <220176.patch.a411a116a5d9@nixpkgs.nixlore.dev>
In-Reply-To: <220176@nixpkgs.nixlore.dev>
References: <220176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220176/commits/a411a116a5d91a8d7ce260a05fe48142366138e4
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--with-gssapi is usually not used anymore and is replaced by --with-krb5

Add tools that handle volume dumps; search, list and extract files from
them.
---
 pkgs/servers/openafs/1.8/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/openafs/1.8/default.nix b/pkgs/servers/openafs/1.8/default.nix
index 8ebed1c27464..bc164c9b963a 100644
--- a/pkgs/servers/openafs/1.8/default.nix
+++ b/pkgs/servers/openafs/1.8/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
 
 
     configureFlagsArray=(
-      "--with-gssapi"
+      "--with-krb5"
       "--sysconfdir=/etc"
       "--localstatedir=/var"
       "--disable-kernel-module"
@@ -108,6 +108,8 @@ stdenv.mkDerivation {
       cp "doc/xml/''${d}"/*.html "$doc/share/doc/openafs/''${d}"
     done
 
+    cp src/tools/dumpscan/{afsdump_dirlist,afsdump_extract,afsdump_scan,dumptool} $out/bin
+
     rm -r $out/lib/openafs
   '' + optionalString withDevdoc ''
     mkdir -p $devdoc/share/devhelp/openafs/doxygen
