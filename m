From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] Add nzyme as a package
Date: Wed, 13 Oct 2021 10:01:32 +0000
Message-ID: <141480.patch.ca738f7028cc@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/ca738f7028cc34451256bb9fd4a8b6ded387bfd5
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/nzyme/default.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/servers/web-apps/nzyme/default.nix

diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
new file mode 100644
index 000000000000..1986653e1e84
--- /dev/null
+++ b/pkgs/servers/web-apps/nzyme/default.nix
@@ -0,0 +1,25 @@
+# a simple derivation for nyzme, a wIDS for the raspberry pi
+
+
+{ stdenv, fetchurl, jre }:
+stdenv.mkDerivation rec {
+    name = "nzyme-${version}";
+    version = "1.1.1";
+
+    builder = ./builder.sh;
+
+    src = fetchurl {
+        url = "https://assets.nzyme.org/releases/nzyme-1.1.1.jar";
+        sha256 = "1ygbblgqqwad389g2szabdacc218b4bvm240fk4l73x7w8halr9b";
+    };
+
+    buildInputs = [ ];
+    unpackPhase = "";
+    inherit jre;
+
+    meta = {
+        homepage = "https://www.nzyme.org/";
+        description = "The nzyme project uses WiFi adapters in monitor mode to scan the frequencies for suspicious behavior, specifically rogue access points and known WiFi attack platforms.";
+        license = stdenv.lib.licenses.sspl;
+    };
+}
