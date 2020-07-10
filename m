From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-mirage: init at 0.5.1
Date: Fri, 10 Jul 2020 14:14:45 +0000
Message-ID: <92851.patch.71a3d6486d41@nixpkgs.nixlore.dev>
In-Reply-To: <92851@nixpkgs.nixlore.dev>
References: <92851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92851/commits/71a3d6486d41e98db426037a468e1204a8098bc9
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/mirage/default.nix     | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/mirage/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
new file mode 100644
index 000000000000..25a606ab6773
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/mirage/default.nix
@@ -0,0 +1,55 @@
+{ mkDerivation
+, lib
+, fetchFromGitHub
+, qmake
+, makeWrapper
+, qtquickcontrols2
+, pyotherside
+, qtgraphicaleffects
+, python3Packages
+}:
+
+mkDerivation rec {
+  pname = "mirage";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "mirukana";
+    repo = "mirage";
+    rev = "v${version}";
+    sha256 = "15kcac92h82vina3rn08m35y71h7h76hkyys42sa95hxbl3gpi21";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ qmake makeWrapper python3Packages.wrapPython ];
+  buildInputs = [
+    qtquickcontrols2
+    pyotherside
+    qtgraphicaleffects
+  ];
+  pythonPath = with python3Packages; [
+    aiofiles
+    filetype
+    matrix-nio
+    appdirs
+    cairosvg
+    pymediainfo
+    setuptools
+    html-sanitizer
+    mistune
+    blist
+  ];
+
+  postInstall = ''
+    buildPythonPath "$pythonPath"
+    wrapProgram $out/bin/mirage --prefix PYTHONPATH : "$program_PYTHONPATH"
+  '';
+
+
+  meta = with lib; {
+    description = "A fancy, customizable, keyboard-operable Matrix chat client for encrypted and decentralized communication.";
+    homepage = "https://github.com/mirukana/mirage";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ atemu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 078d5f6517dc..cb845d9d1cf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20977,6 +20977,8 @@ in
 
   matrix-recorder = callPackage ../applications/networking/instant-messengers/matrix-recorder {};
 
+  matrix-mirage = qt5.callPackage ../applications/networking/instant-messengers/mirage { };
+
   mblaze = callPackage ../applications/networking/mailreaders/mblaze { };
 
   mcpp = callPackage ../development/compilers/mcpp { };
