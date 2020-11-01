From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] anbox: override lxc version
Date: Sun, 01 Nov 2020 10:48:10 +0000
Message-ID: <102341.patch.af69f939639f@nixpkgs.nixlore.dev>
In-Reply-To: <102341@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341/commits/af69f939639f8fd9380bd4973acc9f880462e5ae
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/anbox/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
index d684e24db914..dab3c6ff9e8c 100644
--- a/pkgs/os-specific/linux/anbox/default.nix
+++ b/pkgs/os-specific/linux/anbox/default.nix
@@ -76,7 +76,15 @@ stdenv.mkDerivation rec {
     libcap
     libdwarf
     libGL
-    lxc
+    # Broken with lxc 4.0.7 or later
+    # https://github.com/anbox/anbox/issues/1801
+    (lxc.overrideAttrs (old: rec {
+      version = "4.0.6";
+      src = fetchurl {
+        url = "https://linuxcontainers.org/downloads/lxc/lxc-${version}.tar.gz";
+        sha256 = "0qz4l7mlhq7hx53q606qgvkyzyr01glsw290v8ppzvxn1fydlrci";
+      };
+    }))
     mesa
     properties-cpp
     protobuf protobufc
