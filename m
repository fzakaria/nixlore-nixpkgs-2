From: "Tobias Poschwatta" <poschwatta@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: add default rndc.conf
Date: Fri, 03 Jun 2022 14:50:14 +0000
Message-ID: <176126.patch.53c3bec163ea@nixpkgs.nixlore.dev>
In-Reply-To: <176126@nixpkgs.nixlore.dev>
References: <176126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176126/commits/53c3bec163ea284fda384f17dded1d9f32faf065
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/bind/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index 7b56061a4aa8..359aec242f58 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -67,6 +67,15 @@ stdenv.mkDerivation rec {
     for f in "$lib/lib/"*.la "$dev/bin/"bind*-config; do
       sed -i "$f" -e 's|-L${openssl.dev}|-L${lib.getLib openssl}|g'
     done
+
+    cat <<EOF >$out/etc/rndc.conf
+    include "/etc/bind/rndc.key";
+    options {
+        default-key "rndc-key";
+        default-server 127.0.0.1;
+        default-port 953;
+    };
+    EOF
   '';
 
   doCheck = false; # requires root and the net
