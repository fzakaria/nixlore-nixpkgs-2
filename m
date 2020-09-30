From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meli: alpha-0.6.1 -> alpha-0.6.2
Date: Wed, 30 Sep 2020 13:22:18 +0000
Message-ID: <99171.patch.2285e35eac05@nixpkgs.nixlore.dev>
In-Reply-To: <99171@nixpkgs.nixlore.dev>
References: <99171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99171/commits/2285e35eac054cfd1717e2c076e8b34209a24c88
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade to [alpha-0.6.2](https://git.meli.delivery/meli/meli/releases/tag/alpha-0.6.2).
---
 .../networking/mailreaders/meli/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
index 1a6ae282a8dd..1abaeb6f1656 100644
--- a/pkgs/applications/networking/mailreaders/meli/default.nix
+++ b/pkgs/applications/networking/mailreaders/meli/default.nix
@@ -15,15 +15,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "meli";
-  version = "alpha-0.6.1";
+  version = "alpha-0.6.2";
 
   src = fetchgit {
     url = "https://git.meli.delivery/meli/meli.git";
     rev = version;
-    sha256 = "0fs3wccbdfxf4nmx9l5wy7qpjk4r11qg0fc59y0pdvjrrslcjsds";
+    sha256 = "0ycyksrrp4llwklzx3ipac8hmpfxa1pa7dqsm82wic0f6p5d1dp6";
   };
 
-  cargoSha256 = "sha256:19j7jrizp7yifmqwrmnv66pka7131jl7ks4zgs3nr5gbb28zvdrz";
+  cargoSha256 = "sha256:0lxwhb2c16w5z7rqzch0ij8n8hxb5xcin31w9i28mzv1xm7sg8ks";
 
   cargoBuildFlags = lib.optional withNotmuch "--features=notmuch";
 
@@ -35,9 +35,10 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     mkdir -p $out/share/man/man1
-    gzip < meli.1 > $out/share/man/man1/meli.1.gz
+    gzip < docs/meli.1 > $out/share/man/man1/meli.1.gz
     mkdir -p $out/share/man/man5
-    gzip < meli.conf.5 > $out/share/man/man5/meli.conf.5.gz
+    gzip < docs/meli.conf.5 > $out/share/man/man5/meli.conf.5.gz
+    gzip < docs/meli-themes.5 > $out/share/man/man5/meli-themes.5.gz
   '';
 
   meta = with stdenv.lib; {
