From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.integers_stubs_js: init at 1.0
Date: Sat, 03 Sep 2022 07:23:06 +0000
Message-ID: <189556.patch.9b4222300672@nixpkgs.nixlore.dev>
In-Reply-To: <189556@nixpkgs.nixlore.dev>
References: <189556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189556/commits/9b4222300672747e745860f6fd6d5533f66e68c9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../integers_stubs_js/default.nix             | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/integers_stubs_js/default.nix

diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
new file mode 100644
index 000000000000..fc06efae7e04
--- /dev/null
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -0,0 +1,28 @@
+{
+  lib, fetchFromGitHub, buildDunePackage
+, zarith_stubs_js
+}:
+
+buildDunePackage rec {
+  pname = "integers_stubs_js";
+  version = "1.0";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "o1-labs";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-lg5cX9/LQlVmR42XcI17b6KaatnFO2L9A9ZXfID8mTY=";
+  };
+
+  propagatedBuildInputs = [ zarith_stubs_js ];
+  doCheck = true;
+
+  meta = {
+    description = "Javascript stubs for the integers library in js_of_ocaml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bezmuth ];
+    inherit (src.meta) homepage;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 19bef0b7c05b..30437fb92cfb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -533,6 +533,8 @@ let
 
     integers = callPackage ../development/ocaml-modules/integers { };
 
+    integers_stubs_js = callPackage ../development/ocaml-modules/integers_stubs_js { };
+
     io-page = callPackage ../development/ocaml-modules/io-page { };
 
     ipaddr = callPackage ../development/ocaml-modules/ipaddr { };
