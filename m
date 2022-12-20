From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.httpaf-lwt-unix: init at 0.7.1
Date: Tue, 20 Dec 2022 08:31:48 +0000
Message-ID: <206977.patch.eca251042493@nixpkgs.nixlore.dev>
In-Reply-To: <206977@nixpkgs.nixlore.dev>
References: <206977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206977/commits/eca2510424937273433c820e94347055f5231147
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/httpaf/lwt-unix.nix         | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/httpaf/lwt-unix.nix

diff --git a/pkgs/development/ocaml-modules/httpaf/lwt-unix.nix b/pkgs/development/ocaml-modules/httpaf/lwt-unix.nix
new file mode 100644
index 000000000000..9b78d7bf6401
--- /dev/null
+++ b/pkgs/development/ocaml-modules/httpaf/lwt-unix.nix
@@ -0,0 +1,22 @@
+{ lib, buildDunePackage
+, httpaf
+, faraday-lwt-unix
+, lwt
+}:
+
+buildDunePackage {
+  pname = "httpaf-lwt-unix";
+  inherit (httpaf) version src;
+  duneVersion = "3";
+  minimalOCamlVersion = "4.08";
+
+  propagatedBuildInputs = [
+    faraday-lwt-unix
+    httpaf
+    lwt
+  ];
+
+  meta = httpaf.meta // {
+    description = "Lwt support for http/af";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 37c5e233a8b1..d39e96a7c80d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -610,6 +610,8 @@ let
 
     httpaf = callPackage ../development/ocaml-modules/httpaf { };
 
+    httpaf-lwt-unix = callPackage ../development/ocaml-modules/httpaf/lwt-unix.nix { };
+
     index = callPackage ../development/ocaml-modules/index { };
 
     inifiles = callPackage ../development/ocaml-modules/inifiles { };
