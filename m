From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.multipart-form-data: init at 0.3.0
Date: Tue, 20 Dec 2022 08:31:47 +0000
Message-ID: <206977.patch.afbfba530bcc@nixpkgs.nixlore.dev>
In-Reply-To: <206977@nixpkgs.nixlore.dev>
References: <206977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206977/commits/afbfba530bccc5bb8e67872e3d0553a5ed8eb803
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../multipart-form-data/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/multipart-form-data/default.nix

diff --git a/pkgs/development/ocaml-modules/multipart-form-data/default.nix b/pkgs/development/ocaml-modules/multipart-form-data/default.nix
new file mode 100644
index 000000000000..126e77f6f240
--- /dev/null
+++ b/pkgs/development/ocaml-modules/multipart-form-data/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitHub, buildDunePackage
+, lwt, lwt_ppx, stringext
+, alcotest }:
+
+buildDunePackage rec {
+  pname = "multipart-form-data";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "cryptosense";
+    repo = pname;
+    rev = version;
+    hash = "sha256-3MYJDvVbPIv/JDiB9nKcLRFC5Qa0afyEfz7hk8MWRII=";
+  };
+
+  nativeBuildInputs = [ lwt_ppx ];
+  propagatedBuildInputs = [ lwt stringext ];
+
+  duneVersion = "3";
+
+  doCheck = true;
+  checkInputs = [ alcotest ];
+
+  meta = {
+    description = "Parser for multipart/form-data (RFC2388)";
+    homepage = "https://github.com/cryptosense/multipart-form-data";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 39503ee138b1..37c5e233a8b1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -934,6 +934,8 @@ let
 
     mtime =  callPackage ../development/ocaml-modules/mtime { };
 
+    multipart-form-data =  callPackage ../development/ocaml-modules/multipart-form-data { };
+
     mustache =  callPackage ../development/ocaml-modules/mustache { };
 
     netchannel = callPackage ../development/ocaml-modules/netchannel { };
