From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbmonster: init at unstable-2022-09-17
Date: Sun, 18 Sep 2022 10:06:57 +0000
Message-ID: <191772.patch.76af73962339@nixpkgs.nixlore.dev>
In-Reply-To: <191772@nixpkgs.nixlore.dev>
References: <191772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191772/commits/76af73962339983f4c317218920d93442b95ead9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/dbmonster/default.nix | 56 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/tools/security/dbmonster/default.nix

diff --git a/pkgs/tools/security/dbmonster/default.nix b/pkgs/tools/security/dbmonster/default.nix
new file mode 100644
index 000000000000..13d0cded0a3e
--- /dev/null
+++ b/pkgs/tools/security/dbmonster/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, aircrack-ng
+, fetchFromGitHub
+, iproute2
+, networkmanager
+, python3
+, tshark
+, wirelesstools
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dbmonster";
+  version = "unstable-2022-09-17";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "90N45-d3v";
+    repo = "dBmonster";
+    rev = "4c79549079782a2991309120a55c8158701a9b70";
+    hash = "sha256-9RP3LmZF7P2c0+Jt/kMSVPb4cBtyH6P3FZ5UrQpBP0I=";
+  };
+
+  propagatedBuildInputs = [
+    aircrack-ng
+    iproute2
+    networkmanager
+    tshark
+    wirelesstools
+  ] ++ (with python3.pkgs; [
+    matplotlib
+  ]);
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD dBmonster.py $out/bin/$pname.py
+
+    makeWrapper ${python3.interpreter} $out/bin/$pname \
+      --set PYTHONPATH "$PYTHONPATH:$out/bin/$pname" \
+      --add-flags "-O $out/bin/$pname.py"
+
+    runHook postInstall
+  '';
+
+  # Only script available
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Tool to track WiFi devices by signal strength";
+    homepage = "https://github.com/90N45-d3v/dBmonster";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c30e5a9a8db6..7076a4eda112 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13313,6 +13313,8 @@ with pkgs;
 
   dbmate = callPackage ../development/tools/database/dbmate { };
 
+  dbmonster = callPackage ../tools/security/dbmonster { };
+
   devpi-client = python3Packages.callPackage ../development/tools/devpi-client {};
 
   devpi-server = callPackage ../development/tools/devpi-server {};
