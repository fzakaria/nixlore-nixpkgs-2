From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.easy_logging: init at 0.8.2
Date: Wed, 22 Dec 2021 09:31:43 +0000
Message-ID: <151722.patch.fe1617402f5b@nixpkgs.nixlore.dev>
In-Reply-To: <151722@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722/commits/fe1617402f5b304d79c6931543b259ff8a699fe1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/easy_logging/default.nix    | 37 +++++++++++++++++++
 .../easy_logging_yojson/default.nix           | 34 +++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/easy_logging/default.nix
 create mode 100644 pkgs/development/ocaml-modules/easy_logging_yojson/default.nix

diff --git a/pkgs/development/ocaml-modules/easy_logging/default.nix b/pkgs/development/ocaml-modules/easy_logging/default.nix
new file mode 100644
index 000000000000..5d29d244328a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/easy_logging/default.nix
@@ -0,0 +1,37 @@
+{ buildDunePackage
+, lib
+, fetchFromGitHub
+, ocaml
+, calendar
+}:
+
+buildDunePackage rec {
+  pname = "easy_logging";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "sapristi";
+    repo = "easy_logging";
+    rev = "v${version}";
+    sha256 = "Xy6Rfef7r2K8DTok7AYa/9m3ZEV07LlUeMQSRayLBco=";
+  };
+
+  nativeBuildInputs = [
+    ocaml
+  ];
+
+  propagatedBuildInputs = [
+    calendar
+  ];
+
+  useDune2 = true;
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "Module to log messages";
+    homepage = "https://sapristi.github.io/easy_logging/";
+    license = licenses.mpl20;
+    maintainers = [ ];
+    platforms = ocaml.meta.platforms or [];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/easy_logging_yojson/default.nix b/pkgs/development/ocaml-modules/easy_logging_yojson/default.nix
new file mode 100644
index 000000000000..b4aa3dc43418
--- /dev/null
+++ b/pkgs/development/ocaml-modules/easy_logging_yojson/default.nix
@@ -0,0 +1,34 @@
+{ buildDunePackage
+, lib
+, fetchFromGitHub
+, ocaml
+, ppx_deriving
+, ppx_deriving_yojson
+, easy_logging
+}:
+
+buildDunePackage rec {
+  pname = "easy_logging_yojson";
+  inherit (easy_logging) version src;
+
+  nativeBuildInputs = [
+    ocaml
+  ];
+
+  propagatedBuildInputs = [
+    ppx_deriving
+    ppx_deriving_yojson
+    easy_logging
+  ];
+
+  useDune2 = true;
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "Configuration loader for easy_logging with yojson backend";
+    homepage = "https://sapristi.github.io/easy_logging/";
+    license = licenses.mpl20;
+    maintainers = [ ];
+    platforms = ocaml.meta.platforms or [];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b80eb3f0e559..29284e4ef809 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -327,6 +327,10 @@ let
 
     earlybird = callPackage ../development/ocaml-modules/earlybird { };
 
+    easy_logging = callPackage ../development/ocaml-modules/easy_logging { };
+
+    easy_logging_yojson = callPackage ../development/ocaml-modules/easy_logging_yojson { };
+
     easy-format = callPackage ../development/ocaml-modules/easy-format { };
 
     eigen = callPackage ../development/ocaml-modules/eigen { };
