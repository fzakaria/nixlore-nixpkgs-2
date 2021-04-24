From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.iopath: init at 0.1.8
Date: Sat, 24 Apr 2021 11:30:43 +0000
Message-ID: <120517.patch.c6b619456736@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/c6b619456736df42f2338e9a87bb6c91ebf65a8c
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iopath/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/iopath/default.nix

diff --git a/pkgs/development/python-modules/iopath/default.nix b/pkgs/development/python-modules/iopath/default.nix
new file mode 100644
index 000000000000..bd4b1cecae64
--- /dev/null
+++ b/pkgs/development/python-modules/iopath/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, aiohttp
+, buildPythonPackage
+, fetchFromGitHub
+, portalocker
+, pytorch
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "iopath";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "facebookresearch";
+    repo = "iopath";
+    rev = "v${version}";
+    sha256 = "1v79z6rja4q21na31mzs6ff63as8k6gpssi2d0wpikgzk84xva0l";
+  };
+
+  # A few tests do HTTP. One could disable them individually
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    tqdm
+    portalocker
+    pytorch
+  ];
+
+  meta = with lib; {
+    description = "A python library that provides common I/O interface across different storage backends";
+    homepage = "https://github.com/facebookresearch/iopath";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b4fa24e4135..742385810073 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4919,6 +4919,8 @@ self: super: with self; {
 
   ionhash = callPackage ../development/python-modules/ionhash { };
 
+  iopath = callPackage ../development/python-modules/iopath { };
+
   iotawattpy = callPackage ../development/python-modules/iotawattpy { };
 
   iowait = callPackage ../development/python-modules/iowait { };
