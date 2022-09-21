From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] knot-resolver: patch library loading for darwin
Date: Wed, 21 Sep 2022 09:51:43 +0000
Message-ID: <192224.patch.6e37410a1d3e@nixpkgs.nixlore.dev>
In-Reply-To: <192224@nixpkgs.nixlore.dev>
References: <192224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192224/commits/6e37410a1d3e61f5a0c92f4f3d0bb0bfebabb46d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently until now it could never start up on x86_64-darwin :-/

(cherry picked from commit 6d2168c73cf506d5f9e0bac3aed6e2762b6f9d61)
---
 pkgs/servers/dns/knot-resolver/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index 61f105a62bd4..833be5b53429 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -39,6 +39,13 @@ unwrapped = stdenv.mkDerivation rec {
     # ExecStart can't be overwritten in overrides.
     # We need that to use wrapped executable and correct config file.
     sed '/^ExecStart=/d' -i systemd/kresd@.service.in
+
+    # On x86_64-darwin loading by soname fails to find the libs, surprisingly.
+    # Even though they should already be loaded and they're in RPATH, too.
+    for f in daemon/lua/{kres,zonefile}.lua; do
+      substituteInPlace "$f" \
+        --replace "ffi.load(" "ffi.load('${lib.getLib knot-dns}/lib/' .. "
+    done
   ''
     # some tests have issues with network sandboxing, apparently
   + optionalString doInstallCheck ''
