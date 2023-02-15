From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.fuzzytm: init at 2.0.5
Date: Wed, 15 Feb 2023 06:19:54 +0000
Message-ID: <216442.patch.7e0526a69136@nixpkgs.nixlore.dev>
In-Reply-To: <216442@nixpkgs.nixlore.dev>
References: <216442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216442/commits/7e0526a6913663cc4147666e33c668294c5d5092
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fuzzytm/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/fuzzytm/default.nix

diff --git a/pkgs/development/python-modules/fuzzytm/default.nix b/pkgs/development/python-modules/fuzzytm/default.nix
new file mode 100644
index 000000000000..9617464da3c0
--- /dev/null
+++ b/pkgs/development/python-modules/fuzzytm/default.nix
@@ -0,0 +1,35 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, numpy
+, pandas
+, pyfume
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "FuzzyTM";
+  version = "2.0.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IELkjd3/yc2lBYsLP6mms9LEcXOfVtNNooEKCMf9BtU=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pandas
+    pyfume
+    scipy
+  ];
+
+  # Circular dependency on gensim
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Fuzzy Topic Modeling";
+    homepage = "https://github.com/ERijck/FuzzyTM";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6a9e8271a15..af5533610504 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3666,6 +3666,8 @@ self: super: with self; {
 
   fuzzyfinder = callPackage ../development/python-modules/fuzzyfinder { };
 
+  fuzzytm = callPackage ../development/python-modules/fuzzytm { };
+
   fuzzywuzzy = callPackage ../development/python-modules/fuzzywuzzy { };
 
   fvs = callPackage ../development/python-modules/fvs { };
