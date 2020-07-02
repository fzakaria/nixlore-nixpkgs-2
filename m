From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: change default dns servers
Date: Thu, 02 Jul 2020 16:11:38 +0000
Message-ID: <92061.patch.ab2d27e92a4e@nixpkgs.nixlore.dev>
In-Reply-To: <92061@nixpkgs.nixlore.dev>
References: <92061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92061/commits/ab2d27e92a4e88ca55963958e6ee735fda62a912
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default systemd fallbacks to google DNS server. The new default is to first
use Cloudflare than Quad9 than google. The first two should have have better
privacy policies than the google one. Note that this is the default value which
can be overriden by users as well. The default should be a good compromise
between global availability, speed and privacy.
---
 pkgs/os-specific/linux/systemd/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index cda9c9c066a2..fdfe094c2048 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -170,8 +170,22 @@ in stdenv.mkDerivation {
     "-Dman=true"
   ];
 
-  preConfigure = ''
+  preConfigure = let
+    defaultDnsServers = [
+      # We use these public name services, ordered by their privacy policy (hopefully):
+      #  * Cloudflare (https://1.1.1.1/)
+      #  * Quad9 without filtering (https://www.quad9.net/)
+      #  * Google (https://developers.google.com/speed/public-dns/)
+      "1.1.1.1"
+      "9.9.9.10"
+      "8.8.8.8"
+      "2606:4700:4700::1111"
+      "2620:fe::10"
+      "2001:4860:4860::8888"
+    ];
+  in ''
     mesonFlagsArray+=(-Dntp-servers="0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
+    mesonFlagsArray+=("-Ddns-servers=${toString defaultDnsServers}")
     export LC_ALL="en_US.UTF-8";
     # FIXME: patch this in systemd properly (and send upstream).
     # already fixed in f00929ad622c978f8ad83590a15a765b4beecac9: (u)mount
