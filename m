From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init python/pass2csv: init at 0.3.2
Date: Wed, 01 Dec 2021 06:05:13 +0000
Message-ID: <148102.patch.427bfce047a9@nixpkgs.nixlore.dev>
In-Reply-To: <148102@nixpkgs.nixlore.dev>
References: <148102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148102/commits/427bfce047a988027607f04c95f6e6d905a2b7a1
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pass2csv/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pass2csv/default.nix

diff --git a/pkgs/development/python-modules/pass2csv/default.nix b/pkgs/development/python-modules/pass2csv/default.nix
new file mode 100644
index 000000000000..380a0d94258f
--- /dev/null
+++ b/pkgs/development/python-modules/pass2csv/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonApplication, fetchFromGitHub, python-gnupg, lib}:
+
+buildPythonApplication rec {
+  pname = "pass2csv";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "reinefjord";
+    rev = "v${version}";
+    sha256 = "sha256:1al2y2x4cwvaz9kcxfyqfvbnr99dykiycg2h6kgwqmh5hih0y221";
+  };
+
+  propagatedBuildInputs = [ python-gnupg ];
+
+  meta = with lib; {
+    description = "Export pass(1), 'the standard unix password manager', to CSV.";
+    homepage = "https://github.com/reinefjord/pass2csv";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Scriptkiddi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7bf6e52459c7..a1f6e6f710fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5574,6 +5574,8 @@ in {
 
   passlib = callPackage ../development/python-modules/passlib { };
 
+  pass2csv = callPackage ../development/python-modules/pass2csv { };
+
   paste = callPackage ../development/python-modules/paste { };
 
   pastedeploy = callPackage ../development/python-modules/pastedeploy { };
