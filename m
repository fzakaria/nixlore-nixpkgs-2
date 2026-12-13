From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: link without flat namespace on darwin after tests
Date: Sun, 13 Dec 2026 20:37:09 +0000
Message-ID: <602011.patch.c3e1de422d7d@nixpkgs.nixlore.dev>
In-Reply-To: <602011@nixpkgs.nixlore.dev>
References: <602011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602011/commits/c3e1de422d7d8eb0aff075a7aafd3f857e2f8209
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index fd251c221873..b77445d29a7c 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -369,6 +369,19 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  # The tests interpose symbols of libvirt.0.dylib, which needs -flat_namespace.  Flat lookup binds the
+  # installed library to the first image that defines a symbol, so a process that has already loaded
+  # /usr/lib/libcurl.4.dylib (as Python does) runs its curl_global_init instead of that of Nixpkgs curl.
+  # Relink without the flag once the tests have passed.
+  preInstall =
+    if isDarwin then
+      ''
+        sed -i 's/-Wl,-flat_namespace//g' build.ninja
+        ninja -j"$NIX_BUILD_CORES"
+      ''
+    else
+      null;
+
   postInstall = ''
     substituteInPlace $out/bin/virt-xml-validate \
       --replace xmllint ${libxml2}/bin/xmllint
