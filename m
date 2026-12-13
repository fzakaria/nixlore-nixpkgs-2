From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiounifi: use a free port in websocket test
Date: Sun, 13 Dec 2026 20:22:02 +0000
Message-ID: <601999.patch.1089ff0adf04@nixpkgs.nixlore.dev>
In-Reply-To: <601999@nixpkgs.nixlore.dev>
References: <601999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601999/commits/1089ff0adf04cf0a67ed018a4282f86e32ad9b85
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiounifi/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aiounifi/default.nix b/pkgs/development/python-modules/aiounifi/default.nix
index 9889e8cf7faf..d40e5fa1e955 100644
--- a/pkgs/development/python-modules/aiounifi/default.nix
+++ b/pkgs/development/python-modules/aiounifi/default.nix
@@ -34,6 +34,12 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools==84.2.1" "setuptools" \
       --replace-fail "wheel==0.48.0" "wheel"
+
+    # Bind the test server to a free port so concurrent builds do not collide
+    substituteInPlace tests/test_controller.py \
+      --replace-fail "await aiohttp_server(app, port=8443, ssl=ssl_context)" "server = await aiohttp_server(app, ssl=ssl_context)" \
+      --replace-fail 'ClientSession(), "0.0.0.0", username="user", password="pass", ssl_context=False' \
+        'ClientSession(), "0.0.0.0", username="user", password="pass", port=server.port, ssl_context=False'
   '';
 
   build-system = [ setuptools ];
