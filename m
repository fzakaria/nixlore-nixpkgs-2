From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gogdl: init at 0.3
Date: Tue, 23 Aug 2022 05:57:01 +0000
Message-ID: <187960.patch.d63d265c4efa@nixpkgs.nixlore.dev>
In-Reply-To: <187960@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960/commits/d63d265c4efac3d5b1e6aa19b066b88cb75502a0
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gogdl/default.nix    | 36 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/games/gogdl/default.nix

diff --git a/pkgs/games/gogdl/default.nix b/pkgs/games/gogdl/default.nix
new file mode 100644
index 000000000000..2b250aeddf5e
--- /dev/null
+++ b/pkgs/games/gogdl/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, pythonOlder
+, setuptools
+, requests
+}:
+
+buildPythonApplication rec {
+  pname = "gogdl";
+  version = "0.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Heroic-Games-Launcher";
+    repo = "heroic-gogdl";
+    rev = "v${version}";
+    sha256 = "sha256-lVNvmdUK7rjSNVdhDuSxyfuEw2FeZt0rVf9pdtsfgqE=";
+  };
+
+  disabled = pythonOlder "3.8";
+
+  propagatedBuildInputs = [
+    setuptools
+    requests
+  ];
+
+  pythonImportsCheck = [ "gogdl" ];
+
+  meta = with lib; {
+    description = "GOG Downloading module for Heroic Games Launcher";
+    homepage = "https://github.com/Heroic-Games-Launcher/heroic-gogdl";
+    license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ aidalgol ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02cdf1d8ba20..fd7b0ee73d13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33583,6 +33583,8 @@ with pkgs;
 
   gnushogi = callPackage ../games/gnushogi { };
 
+  gogdl = python3Packages.callPackage ../games/gogdl { };
+
   gogui = callPackage ../games/gogui { };
 
   gscrabble = python3Packages.callPackage ../games/gscrabble { };
