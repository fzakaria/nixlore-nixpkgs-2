From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_show: init at 0.2.1
Date: Tue, 06 Jun 2023 12:42:22 +0000
Message-ID: <236275.patch.177ffc69fe83@nixpkgs.nixlore.dev>
In-Reply-To: <236275@nixpkgs.nixlore.dev>
References: <236275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236275/commits/177ffc69fe83f4fcd395ca6491f54a7aa5ff4f54
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_show/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_show/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_show/default.nix b/pkgs/development/ocaml-modules/ppx_show/default.nix
new file mode 100644
index 000000000000..6d33e0f0c163
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_show/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildDunePackage, fetchFromGitHub
+, stdcompat, ppxlib
+}:
+
+buildDunePackage rec {
+  pname = "ppx_show";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "thierry-martinez";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-YwWAdOtb0zg2hqNkGRiigz/Pci8Jy/QD+WyUEohEsns=";
+  };
+
+  buildInputs = [
+    stdcompat
+    ppxlib
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/thierry-martinez/${pname}";
+    description = "OCaml PPX deriver for deriving show based on ppxlib";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ niols ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ef5f5d1e7aae..d80eabe8c6bf 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1373,6 +1373,8 @@ let
 
     ppx_repr = callPackage ../development/ocaml-modules/repr/ppx.nix { };
 
+    ppx_show = callPackage ../development/ocaml-modules/ppx_show { };
+
     ppx_tools =
       if lib.versionAtLeast ocaml.version "4.02"
       then callPackage ../development/ocaml-modules/ppx_tools {}
