From: "edjroot" <edjroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.quickfix: init at 1.15.1
Date: Sun, 13 Feb 2022 05:31:24 +0000
Message-ID: <159750.patch.62f84a27fb25@nixpkgs.nixlore.dev>
In-Reply-To: <159750@nixpkgs.nixlore.dev>
References: <159750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159750/commits/62f84a27fb25b6b3afc97e348b190d948e90cd85
X-GitHub-Login: edjroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quickfix/default.nix       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/quickfix/default.nix

diff --git a/pkgs/development/python-modules/quickfix/default.nix b/pkgs/development/python-modules/quickfix/default.nix
new file mode 100644
index 000000000000..2e34ada99171
--- /dev/null
+++ b/pkgs/development/python-modules/quickfix/default.nix
@@ -0,0 +1,19 @@
+{ lib, stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "quickfix";
+  version = "1.15.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-41ZK0t0VWJLcdEltb02xeUvY+fdEUMy7RVcf+qKBXaI=";
+  };
+
+  meta = with lib; {
+    description = "FIX Engine Library";
+    homepage = "https://github.com/quickfix/quickfix/";
+    license = licenses.free;
+    maintainers = with maintainers; [ edjroot ];
+    platforms = platforms.linux;
+  };
+}
