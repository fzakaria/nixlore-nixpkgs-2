From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymodbus: use a free port in server stop test
Date: Sun, 13 Dec 2026 20:22:03 +0000
Message-ID: <601999.patch.87cb7776ef82@nixpkgs.nixlore.dev>
In-Reply-To: <601999@nixpkgs.nixlore.dev>
References: <601999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601999/commits/87cb7776ef8292b08c8cd45cbefec98092833b01
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodbus/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index 76c4e7e44879..9a916c3db781 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -27,6 +27,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-0SP9Dm2Kedm6ozjlqydHGNi1O/DwIOTXk6WQUQcLtzo=";
   };
 
+  postPatch = ''
+    # Bind the test server to a free port so concurrent builds do not collide
+    substituteInPlace test/server/test_startstop.py \
+      --replace-fail '("127.0.0.1", 9118)' '("127.0.0.1", 0)'
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   build-system = [ setuptools ];
