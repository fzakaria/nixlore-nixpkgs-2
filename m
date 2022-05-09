From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] promise_jsoo: init at 0.3.1
Date: Mon, 09 May 2022 13:47:18 +0000
Message-ID: <172194.patch.74b96d41d5b4@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/74b96d41d5b48f0cdc0220bce7c8f510e5e0be34
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/promise_jsoo/default.nix    | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/promise_jsoo/default.nix

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
new file mode 100644
index 000000000000..7c7773c0eaad
--- /dev/null
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api, ojs }:
+
+let
+  owner = "mnxn";
+in
+buildDunePackage rec {
+  pname = "promise_jsoo";
+  version = "0.3.1";
+  minimumOCamlVersion = "4.02";
+  useDune2 = lib.versionAtLeast ocaml.version "4.08";
+
+  src = fetchurl {
+    url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
+    sha256 = "00pjnsbv0yv3hhxbbl8dsljgr95kjgi9w8j1x46gjyxg9zayrxzl";
+  };
+
+  buildInputs = [
+    js_of_ocaml
+    ppxlib
+    js_of_ocaml-ppx
+    gen_js_api
+  ];
+  propagatedBuildInputs = [ ojs ];
+
+  meta = {
+    homepage = "https://github.com/${owner}/${pname}";
+    description = "Js_of_ocaml bindings to JS Promises with supplemental functions";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jayesh-bhoot ];
+  };
+}
+
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c75e92da4ee2..1dbd23f594c0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1238,6 +1238,8 @@ let
 
     progress = callPackage ../development/ocaml-modules/progress { };
 
+    promise_jsoo = callPackage ../development/ocaml-modules/promise_jsoo { };
+
     ptmap = callPackage ../development/ocaml-modules/ptmap { };
 
     ptset = callPackage ../development/ocaml-modules/ptset { };
