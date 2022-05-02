From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] pyamlboot: init at unstable-2021-xx-yy
Date: Mon, 02 May 2022 19:56:39 +0000
Message-ID: <171308.patch.6b480e8a34e6@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/6b480e8a34e6e5d16a22d113a776c9ac784be9ea
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/pyamlboot/default.nix | 41 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  4 ++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/pyamlboot/default.nix

diff --git a/pkgs/tools/pyamlboot/default.nix b/pkgs/tools/pyamlboot/default.nix
new file mode 100644
index 000000000000..9236ef11f817
--- /dev/null
+++ b/pkgs/tools/pyamlboot/default.nix
@@ -0,0 +1,41 @@
+{ lib, fetchFromGitHub, pythonPackages
+# , libsepol, libselinux, checkpolicy
+# , withGraphics ? false
+}:
+
+with lib;
+
+pythonPackages.buildPythonApplication rec {
+  pname = "pyamlboot-unstable";
+  version = "2021-08-17";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "superna9999";
+    repo = "pyamlboot";
+    rev = "ffaaad9503192ece98970b7100a03c54ba58befc";
+    sha256 = "sha256-2TD9UtMcxA29p3K6i5+SDSAVDiFhY1050QWx5MHne3s=";
+  };
+
+  # nativeBuildInputs = [ cython ];
+  # buildInputs = [ libsepol ];
+  propagatedBuildInputs = with pythonPackages; [ setuptools pyusb ];
+
+  # checkInputs = [ tox checkpolicy ];
+  # preCheck = ''
+  #   export CHECKPOLICY=${checkpolicy}/bin/checkpolicy
+  # '';
+
+  # setupPyBuildFlags = [ "-i" ];
+
+  # preBuild = ''
+  #   export SEPOL="${lib.getLib libsepol}/lib/libsepol.a"
+  # '';
+
+  meta = {
+    # description = "SELinux Policy Analysis Tools";
+    # homepage = "https://github.com/SELinuxProject/setools";
+    # license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab9851158623..61d84a347e49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26233,6 +26233,10 @@ with pkgs;
 
   setools = callPackage ../os-specific/linux/setools { };
 
+  pyamlboot = callPackage ../tools/pyamlboot {
+    pythonPackages = python3Packages;
+  };
+
   seturgent = callPackage ../os-specific/linux/seturgent { };
 
   sgx-azure-dcap-client = callPackage ../os-specific/linux/sgx/azure-dcap-client { };
