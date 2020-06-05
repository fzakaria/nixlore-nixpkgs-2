From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.apply_defaults: init at 0.1.4
Date: Fri, 05 Jun 2020 16:15:03 +0000
Message-ID: <89549.patch.70c3a970d478@nixpkgs.nixlore.dev>
In-Reply-To: <89549@nixpkgs.nixlore.dev>
References: <89549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89549/commits/70c3a970d478460a12c6a156adcda49a1dcf3256
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apply_defaults/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/apply_defaults/default.nix

diff --git a/pkgs/development/python-modules/apply_defaults/default.nix b/pkgs/development/python-modules/apply_defaults/default.nix
new file mode 100644
index 000000000000..7d6aa8d6639a
--- /dev/null
+++ b/pkgs/development/python-modules/apply_defaults/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "apply_defaults";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "bcb";
+    repo = pname;
+    rev = version;
+    sha256 = "1nn2mch5spq8mhk741ia7zkb2bgjfn7bzxpavb476jzs38pb39d5";
+  };
+
+  checkInputs = [ pytest ];
+  checkPhase = "pytest";
+
+  meta = with stdenv.lib; {
+    description = "Apply values to optional params";
+    homepage = "https://github.com/bcb/apply_defaults";
+    license = licenses.mit;
+    maintainers = with maintainers; [ prusnak ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00960b457252..99fe4078451b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -197,6 +197,8 @@ in {
 
   aplpy = callPackage ../development/python-modules/aplpy { };
 
+  apply_defaults = callPackage ../development/python-modules/apply_defaults { };
+
   apprise = callPackage ../development/python-modules/apprise { };
 
   arrayqueues = callPackage ../development/python-modules/arrayqueues { };
