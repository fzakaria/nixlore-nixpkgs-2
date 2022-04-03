From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] goosepaper: init at 0.5.0 (WIP)
Date: Sun, 03 Apr 2022 13:39:02 +0000
Message-ID: <167039.patch.bcfe7c234ca0@nixpkgs.nixlore.dev>
In-Reply-To: <167039@nixpkgs.nixlore.dev>
References: <167039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167039/commits/bcfe7c234ca0b4995f79ab4a75682cf85e5fe81a
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/goosepaper/default.nix | 95 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/applications/misc/goosepaper/default.nix

diff --git a/pkgs/applications/misc/goosepaper/default.nix b/pkgs/applications/misc/goosepaper/default.nix
new file mode 100644
index 000000000000..28cacf10bd11
--- /dev/null
+++ b/pkgs/applications/misc/goosepaper/default.nix
@@ -0,0 +1,95 @@
+{ lib
+, fetchFromGitHub
+
+# goosepaper
+, buildPythonApplication
+, lxml
+, feedparser
+, readability-lxml
+, ebooklib
+, pandas
+, requests
+, weasyprint
+, beautifulsoup4
+
+# rmapy fork
+, buildPythonPackage
+, pyaml
+}:
+
+let
+
+  # Custom fork of "rmapi", used only in "goosepaper"
+  rmapy = buildPythonPackage rec {
+    pname = "rmapy";
+    version = "unstable-2022-01-14";
+
+    src = fetchFromGitHub {
+      owner = "j6k4m8";
+      repo = pname;
+      rev = "61c2885b9c6761cbd8bd33c5f830c00444b55e3c";
+      sha256 = "sha256-qrmcpKXsEVYBTDn+7eVxzRMUkhgzrfbTFH12xTv5dj0=";
+    };
+
+    postPatch = ''
+      substituteInPlace setup.py \
+        --replace 'pyaml==19.4.1' 'pyaml'
+    '';
+
+    propagatedBuildInputs = [
+      requests
+      pyaml
+    ];
+
+    pythonImportsCheck = [ "rmapy" ];
+
+    meta = with lib; {
+      description = "FORK PARTY! A unofficial python module for interacting with the Remarkable Cloud.";
+      homepage = "https://github.com/j6k4m8/rmapy";
+      license = licenses.mit;
+    };
+  };
+
+in buildPythonApplication rec {
+  pname = "goosepaper";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "j6k4m8";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-RKz84yZKFy5HOYYWcPkAFdOI+/zK2Jy9BvYetTuG4cA=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace bs4 beautifulsoup4
+
+    # Missing dependency for this provider
+    sed -i '/MultiTwitterStoryProvider/d' **/*.py
+  '';
+
+  propagatedBuildInputs = [
+    lxml
+    feedparser
+    readability-lxml
+    ebooklib
+    pandas
+    requests
+    weasyprint
+    beautifulsoup4
+    rmapy
+    # TODO: "twint" for Twitter story provider
+  ];
+
+  doCheck = false;  # Tests want to connect to the Internet
+
+  pythonImportsCheck = [ "goosepaper" ];
+
+  meta = with lib; {
+    description = "generate and deliver a daily newspaper to you or your remarkable tablet";
+    homepage = "https://github.com/j6k4m8/goosepaper";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ pacien ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60ae4faa4391..35c21a4e41ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25985,6 +25985,8 @@ with pkgs;
     python = python3;
   };
 
+  goosepaper = python3Packages.callPackage ../applications/misc/goosepaper { };
+
   gopher = callPackage ../applications/networking/gopher/gopher { };
 
   gophernotes = callPackage ../applications/editors/gophernotes { };
