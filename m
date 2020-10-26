From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.pkgs.orjson: init at 3.4.1, mark as broken
Date: Mon, 26 Oct 2020 15:00:30 +0000
Message-ID: <101771.patch.d3722a377fbb@nixpkgs.nixlore.dev>
In-Reply-To: <101771@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771/commits/d3722a377fbb18f945abc5dd8221138233d0467f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orjson/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/orjson/default.nix

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
new file mode 100644
index 000000000000..a4f5d077fdee
--- /dev/null
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, maturin
+, fetchFromGitHub
+, wheel
+, toml
+}:
+
+buildPythonPackage rec {
+  pname = "orjson";
+  version = "3.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ijl";
+    repo = pname;
+    rev = version;
+    sha256 = "2+CZ4K4Sijt3ksjD6pVteRNNf+4z0iwZQon11b0+nyk=";
+  };
+
+  format = "pyproject";
+
+  nativeBuildInputs = [
+    maturin
+    wheel
+    toml
+  ];
+
+  meta = {
+    description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
+    license = with lib.licenses; [ 
+      asl20
+      mit
+    ];
+    homepage = "https://github.com/ijl/orjson";
+    broken = true; # Requires rust nightly
+  };
+
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3dc75bf912b4..aeda4615d05f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4244,6 +4244,8 @@ in {
 
   orderedset = callPackage ../development/python-modules/orderedset { };
 
+  orjson = callPackage ../development/python-modules/orjson { };
+
   orm = callPackage ../development/python-modules/orm { };
 
   ortools = (toPythonModule (pkgs.or-tools.override { inherit (self) python; })).python;
