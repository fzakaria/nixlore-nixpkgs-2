From: "IceDBorn" <github.envenomed@dralias.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add protonup-ng
Date: Mon, 26 Sep 2022 17:12:16 +0000
Message-ID: <193062.patch.49f41174336d@nixpkgs.nixlore.dev>
In-Reply-To: <193062@nixpkgs.nixlore.dev>
References: <193062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193062/commits/49f41174336db77b0d898c97c70e0efbc27b1ec1
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/protonup-ng/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/protonup-ng/default.nix

diff --git a/pkgs/development/python-modules/protonup-ng/default.nix b/pkgs/development/python-modules/protonup-ng/default.nix
new file mode 100644
index 000000000000..f8a61362ca51
--- /dev/null
+++ b/pkgs/development/python-modules/protonup-ng/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, pythonOlder, fetchPypi, requests, configparser }:
+
+buildPythonPackage rec {
+  pname = "protonup-ng";
+  version = "0.2.1";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "rys9Noa3+w4phttfcI1OGEDfHMy8s80bm8kM8TzssQA=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "argparse" ""
+  '';
+
+  propagatedBuildInputs = [ requests configparser ];
+
+  doCheck = false; # protonup does not have any tests
+  pythonImportsCheck = [ "protonup" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cloudishBenne/protonup-ng";
+    description = "ProtonUp-ng: CLI program and API to automate the installation and update of GloriousEggroll's Proton-GE";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ icedborn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b7297191de4..f3b87f76ef55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34079,6 +34079,8 @@ with pkgs;
 
   protonup = with python3Packages; toPythonApplication protonup;
 
+  protonup-ng = with python3Packages; toPythonApplication protonup-ng;
+
   steam-rom-manager = callPackage ../tools/games/steam-rom-manager {};
 
   sdlpop = callPackage ../games/sdlpop { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa8e9c9cfc35..8a8a8558dc7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7267,6 +7267,8 @@ in {
 
   protonup = callPackage ../development/python-modules/protonup { };
 
+  protonup-ng = callPackage ../development/python-modules/protonup-ng { };
+
   protonvpn-nm-lib = callPackage ../development/python-modules/protonvpn-nm-lib {
     pkgs-systemd = pkgs.systemd;
   };
