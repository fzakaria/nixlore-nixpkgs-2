From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamline: init at 1.2
Date: Thu, 27 Oct 2022 07:20:41 +0000
Message-ID: <198020.patch.e091b8ebb8b7@nixpkgs.nixlore.dev>
In-Reply-To: <198020@nixpkgs.nixlore.dev>
References: <198020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198020/commits/e091b8ebb8b7b9875bbb1165d80aeb10be7ba31c
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamline/default.nix        | 21 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocamline/default.nix

diff --git a/pkgs/development/ocaml-modules/ocamline/default.nix b/pkgs/development/ocaml-modules/ocamline/default.nix
new file mode 100644
index 000000000000..694988df7dc7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocamline/default.nix
@@ -0,0 +1,21 @@
+{ buildDunePackage, linenoise, fetchFromGitHub, lib }:
+
+buildDunePackage rec {
+  pname = "ocamline";
+  version = "1.2";
+  src = fetchFromGitHub {
+    owner = "chrisnevers";
+    repo = pname;
+    rev = version;
+    sha256 = "Sljm/Bfr2Eo0d75tmJRuWUkkfHUYQ0g27+FzXBePnVg=";
+  };
+
+  propagatedBuildInputs = [ linenoise ];
+
+  meta = with lib; {
+    homepage = "https://chrisnevers.github.io/ocamline/";
+    description = "Command line interface for user input";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mgttlinger ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ae1536402941..e929a59cd70f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -984,6 +984,8 @@ let
 
     ocamlify = callPackage ../development/tools/ocaml/ocamlify { };
 
+    ocamline = callPackage ../development/ocaml-modules/ocamline { };
+
     jsonrpc = callPackage ../development/ocaml-modules/ocaml-lsp/jsonrpc.nix { };
     lsp = callPackage ../development/ocaml-modules/ocaml-lsp/lsp.nix { };
     ocaml-lsp = callPackage ../development/ocaml-modules/ocaml-lsp { };
