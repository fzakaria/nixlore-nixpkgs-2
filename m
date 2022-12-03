From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remy: init at df2c1ae
Date: Sat, 03 Dec 2022 15:28:53 +0000
Message-ID: <204302.patch.38c07bdd2b77@nixpkgs.nixlore.dev>
In-Reply-To: <204302@nixpkgs.nixlore.dev>
References: <204302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204302/commits/38c07bdd2b770e3283f844441b3336acfa77e8bb
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/remarkable/remy/default.nix          | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/misc/remarkable/remy/default.nix

diff --git a/pkgs/applications/misc/remarkable/remy/default.nix b/pkgs/applications/misc/remarkable/remy/default.nix
new file mode 100644
index 000000000000..b04f5ceb8cfd
--- /dev/null
+++ b/pkgs/applications/misc/remarkable/remy/default.nix
@@ -0,0 +1,55 @@
+{ lib, buildPythonApplication, fetchPypi, fetchFromGitHub, python3Packages, qt5 }:
+let
+  pypdf2 = python3Packages.pypdf2.overrideAttrs (oldAttrs: rec {
+    pname = "PyPDF2";
+    version = "1.28.4";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-BM5CzQVweIH+28oxZHRFEYBf6MMGGK5M+yuUDjNo1a0=";
+    };
+    # Tests broken on Python 3.x
+    unittestCheckPhase = "true";
+    doCheck = false;
+  });
+in
+buildPythonApplication rec {
+  pname = "remy";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "bordaigorl";
+    repo = "remy";
+    rev = "df2c1aec2efe8ba8f1f2ae098478eb8f580188dd";
+    sha256 = "sha256-kbeNoQgEJetoStaVodmLVcWWDNj5g4k7r9PdhzAqVvQ=";
+  };
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    sip
+    arrow
+    paramiko
+    pyqt5
+    pypdf2
+  ];
+
+  # no tests
+  doCheck = false;
+  pythonImportsCheck = [ "remy" ];
+
+  preBuild = ''
+      ${python3Packages.pyqt5}/bin/pyrcc5 -o remy/gui/resources.py resources.qrc
+  '';
+
+  postFixup = ''
+    wrapQtApp $out/bin/remy
+  '';
+
+  meta = with lib; {
+    description = "Remy, an online & offline manager for the reMarkable tablet";
+    homepage = "https://github.com/bordaigorl/remy";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.phaer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9df56d2890b7..0b65ee11c788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5297,6 +5297,8 @@ with pkgs;
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
+  remy = python3Packages.callPackage ../applications/misc/remarkable/remy { };
+
   restream = callPackage ../applications/misc/remarkable/restream { };
 
   ropgadget = with python3Packages; toPythonApplication ropgadget;
