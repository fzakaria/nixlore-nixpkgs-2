From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tdigest: init at 2.1.1
Date: Tue, 06 Jun 2023 12:42:58 +0000
Message-ID: <236276.patch.011e5ba1b297@nixpkgs.nixlore.dev>
In-Reply-To: <236276@nixpkgs.nixlore.dev>
References: <236276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236276/commits/011e5ba1b2972f230a9d2662445e8232600dc754
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/tdigest/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tdigest/default.nix

diff --git a/pkgs/development/ocaml-modules/tdigest/default.nix b/pkgs/development/ocaml-modules/tdigest/default.nix
new file mode 100644
index 000000000000..29732cc22faf
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tdigest/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub, buildDunePackage
+, core
+}:
+
+buildDunePackage rec {
+  pname = "tdigest";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "SGrondin";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-R1uaCN/6NiW+jdGQiflwfihaidngvaWjJM7UFyR4vxs=";
+  };
+
+  minimalOCamlVersion = "4.08";
+
+  propagatedBuildInputs = [
+    core
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/SGrondin/${pname}";
+    description = "OCaml implementation of the T-Digest algorithm";
+    license = licenses.mit;
+    maintainers = with maintainers; [ niols ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ef5f5d1e7aae..c5b6c4eb0ef6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1577,6 +1577,8 @@ let
 
     tcslib = callPackage ../development/ocaml-modules/tcslib { };
 
+    tdigest = callPackage ../development/ocaml-modules/tdigest { };
+
     telegraml = callPackage ../development/ocaml-modules/telegraml { };
 
     terminal = callPackage ../development/ocaml-modules/terminal { };
