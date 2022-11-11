From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfs4: 0.0.12 -> 0.0.14-tor2
Date: Fri, 11 Nov 2022 20:07:28 +0000
Message-ID: <200749.patch.7deb35dd8c63@nixpkgs.nixlore.dev>
In-Reply-To: <200749@nixpkgs.nixlore.dev>
References: <200749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200749/commits/7deb35dd8c63013f724aff26dd882b8f5e3b76a6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/obfs4/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/obfs4/default.nix b/pkgs/tools/networking/obfs4/default.nix
index 03e1d0ad5af2..ea113180ae4f 100644
--- a/pkgs/tools/networking/obfs4/default.nix
+++ b/pkgs/tools/networking/obfs4/default.nix
@@ -1,16 +1,17 @@
-{ lib, fetchgit, buildGoModule }:
+{ lib
+, fetchurl
+, buildGoModule }:
 
 buildGoModule rec {
   pname = "obfs4";
-  version = "0.0.12";
+  version = "0.0.14-tor2";
 
-  src = fetchgit {
-    url = "https://git.torproject.org/pluggable-transports/obfs4.git";
-    rev = "a564bc3840bc788605e1a8155f4b95ce0d70c6db"; # not tagged
-    sha256 = "0hqk540q94sh4wvm31jjcvpdklhf8r35in4yii7xnfn58a7amfkc";
+  src = fetchurl {
+    url = "https://gitweb.torproject.org/pluggable-transports/obfs4.git/snapshot/obfs4proxy-${version}.tar.gz";
+    hash = "sha256-S/gVj8Lf8ypvgT4DwDL+v0J7NbefBzRdn9zno4+wp0I=";
   };
 
-  vendorSha256 = "0yjanv5piygffpdfysviijl7cql2k0r05bsxnlj4hbamsriz9xqy";
+  vendorSha256 = "sha256-6YnpjgilY4rlMm+Yv6JzLUAN1IUAgN0uYiNKvZwBLqw=";
 
   meta = with lib; {
     description = "A pluggable transport proxy";
