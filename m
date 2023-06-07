From: "Servilio Afre Puentes" <servilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] omemmo-dr: init at 1.0.0
Date: Wed, 07 Jun 2023 19:37:43 +0000
Message-ID: <236505.patch.c1f70a0d651d@nixpkgs.nixlore.dev>
In-Reply-To: <236505@nixpkgs.nixlore.dev>
References: <236505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236505/commits/c1f70a0d651d2abce2561399f238950edcac443a
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omemo-dr/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/omemo-dr/default.nix

diff --git a/pkgs/development/python-modules/omemo-dr/default.nix b/pkgs/development/python-modules/omemo-dr/default.nix
new file mode 100644
index 000000000000..0a1611362753
--- /dev/null
+++ b/pkgs/development/python-modules/omemo-dr/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, cryptography, protobuf }:
+
+buildPythonPackage rec {
+  pname = "omemo-dr";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha512-rR1Dk2+U1HoBsfTzqOMb+B0WEycUsp9u9arISpB6i+w/0QFDMM3AFpz6AuZPeBXRH/Tsiiqjrs2RQXSNLsRpsQ==";
+  };
+
+  propagatedBuildInputs = [ cryptography protobuf ];
+
+  meta = with lib; {
+    homepage = "https://dev.gajim.org/gajim/omemo-dr";
+    description = "OMEMO Double Ratchet";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ servilio ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index afaabefd8e1d..6b5f03b70a77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7460,6 +7460,8 @@ self: super: with self; {
 
   netmap = callPackage ../development/python-modules/netmap { };
 
+  omemo-dr = callPackage ../development/python-modules/omemo-dr { };
+
   onetimepad = callPackage ../development/python-modules/onetimepad { };
 
   openai = callPackage ../development/python-modules/openai { };
