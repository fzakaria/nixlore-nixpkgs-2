From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pythonPackages.HPI: init at 0.0.20200417
Date: Wed, 08 Feb 2023 01:38:32 +0000
Message-ID: <215228.patch.6fba6b0c5643@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228/commits/6fba6b0c5643db5e139c3c71be6e6048fb00a715
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/HPI/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/HPI/default.nix

diff --git a/pkgs/development/python-modules/HPI/default.nix b/pkgs/development/python-modules/HPI/default.nix
new file mode 100644
index 000000000000..8cb808656fca
--- /dev/null
+++ b/pkgs/development/python-modules/HPI/default.nix
@@ -0,0 +1,47 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, appdirs
+, click
+, decorator
+, logzero
+, lxml 
+, more-itertools
+, mypy
+, orjson
+, pandas
+, pytz
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "HPI";
+  version = "0.0.20200417";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-cozMmfBF7D1qCZFjf48wRQaeN4MhdHAAxS8tGp/krK8=";
+  };
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [
+    appdirs
+    click
+    decorator
+    logzero
+    lxml
+    more-itertools
+    mypy
+    orjson
+    pandas
+    pytz
+  ];
+
+  meta = with lib; {
+    description = "Human programming interface";
+    homepage = "https://beepb00p.xyz/hpi.html";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92fea0691668..4cdd675dd7d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4378,6 +4378,8 @@ self: super: with self; {
 
   hpccm = callPackage ../development/python-modules/hpccm { };
 
+  HPI = callPackage ../development/python-modules/HPI { };
+
   hs-dbus-signature = callPackage ../development/python-modules/hs-dbus-signature { };
 
   hsaudiotag3k = callPackage ../development/python-modules/hsaudiotag3k { };
