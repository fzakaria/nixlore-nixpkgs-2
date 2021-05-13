From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archivebox: init at 0.6.2
Date: Thu, 13 May 2021 14:59:26 +0000
Message-ID: <122841.patch.1f0748370f4e@nixpkgs.nixlore.dev>
In-Reply-To: <122841@nixpkgs.nixlore.dev>
References: <122841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122841/commits/1f0748370f4e4aec7659ae5d8dc39b8181f711f1
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backup/archivebox/default.nix             | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/backup/archivebox/default.nix

diff --git a/pkgs/applications/backup/archivebox/default.nix b/pkgs/applications/backup/archivebox/default.nix
new file mode 100644
index 000000000000..163b0ef46312
--- /dev/null
+++ b/pkgs/applications/backup/archivebox/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub, python3Packages, }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "archivebox";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "ArchiveBox";
+    repo = "ArchiveBox";
+    fetchSubmodules = true;
+    rev = "v${version}";
+    sha256 = "sha256-x9UIy8fg8Ya8eBQX9IxUe0yprEY8eez9Im+/0/4rJz8=";
+  };
+
+  prePatch = ''
+    substituteInPlace setup.py --replace 'django>=3.1.3,<3.2' 'django>=3.1.3'
+  '';
+
+  propagatedBuildInputs = with python3Packages; [
+    croniter
+    dateparser
+    django_3
+    django_extensions
+    ipython
+    mypy-extensions
+    python-crontab
+    requests
+    w3lib
+    youtube-dl
+  ];
+
+  meta = with lib; {
+    homepage = "https://archivebox.io/";
+    description = "Open-source self-hosted web archiving";
+    license = licenses.mit;
+    maintainers = with maintainers; [ vojta001 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bf82e86c9d4..1575c3ed0606 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1045,6 +1045,8 @@ in
 
   apitrace = libsForQt514.callPackage ../applications/graphics/apitrace {};
 
+  archivebox = callPackage ../applications/backup/archivebox { };
+
   argtable = callPackage ../development/libraries/argtable { };
 
   arguments = callPackage ../development/libraries/arguments { };
