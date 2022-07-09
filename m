From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnumake-tokenpool: init at unstable-2022-07-05
Date: Sat, 09 Jul 2022 21:36:14 +0000
Message-ID: <180894.patch.e13858b59a37@nixpkgs.nixlore.dev>
In-Reply-To: <180894@nixpkgs.nixlore.dev>
References: <180894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180894/commits/e13858b59a37c7e48aa0eafca55d1f83f15e77fc
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnumake-tokenpool/default.nix             | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/gnumake-tokenpool/default.nix

diff --git a/pkgs/development/python-modules/gnumake-tokenpool/default.nix b/pkgs/development/python-modules/gnumake-tokenpool/default.nix
new file mode 100644
index 000000000000..c92f760383a5
--- /dev/null
+++ b/pkgs/development/python-modules/gnumake-tokenpool/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+}:
+
+buildPythonPackage {
+  pname = "gnumake-tokenpool";
+  version = "unstable-2022-07-05";
+
+  src = fetchFromGitHub {
+    owner = "milahu";
+    repo = "gnumake-tokenpool";
+    rev = "54435c300e3b660cc75ffd8d63e518df322e6891";
+    sha256 = "uHo5fMY7jsjX56gFod3X/seGVt+p8+lBfodGa/oaRsE=";
+  };
+
+  pythonImportsCheck = [
+    "gnumake_tokenpool"
+  ];
+
+  meta = with lib; {
+    description = "jobclient and jobserver for the GNU make tokenpool protocol";
+    homepage = "https://github.com/milahu/gnumake-tokenpool";
+    license = licenses.mit;
+    maintainers = with maintainers; [ milahu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e553cf8addf..832b87bbbbf8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3553,6 +3553,8 @@ in {
 
   gntp = callPackage ../development/python-modules/gntp { };
 
+  gnumake-tokenpool = callPackage ../development/python-modules/gnumake-tokenpool { };
+
   gnureadline = callPackage ../development/python-modules/gnureadline { };
 
   goalzero = callPackage ../development/python-modules/goalzero { };
