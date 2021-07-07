From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] ocamlPackages.resto-cohttp-self-serving-client: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:22 +0000
Message-ID: <129522.patch.9b8cd6e58d29@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/9b8cd6e58d290223fbf933fc0d3a6ba2a7193b10
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../resto/cohttp-self-serving-client.nix      | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix

diff --git a/pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix b/pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix
new file mode 100644
index 000000000000..4dc486066eee
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix
@@ -0,0 +1,22 @@
+{ lib
+, buildDunePackage
+, resto
+, uri
+, resto-cohttp-client
+, resto-cohttp-server
+, cohttp-lwt
+, lwt
+}:
+
+buildDunePackage {
+  pname = "resto-cohttp-self-serving-client";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    uri
+    resto-cohttp-client
+    resto-cohttp-server
+    cohttp-lwt
+    lwt
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 87284df1424e..29a59296fdb8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1166,6 +1166,7 @@ let
     resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
     resto-cohttp = callPackage ../development/ocaml-modules/resto/cohttp.nix { };
     resto-cohttp-client = callPackage ../development/ocaml-modules/resto/cohttp-client.nix { };
+    resto-cohttp-self-serving-client = callPackage ../development/ocaml-modules/resto/cohttp-self-serving-client.nix { };
     resto-cohttp-server = callPackage ../development/ocaml-modules/resto/cohttp-server.nix { };
     resto-directory = callPackage ../development/ocaml-modules/resto/directory.nix { };
     resto-json = callPackage ../development/ocaml-modules/resto/json.nix { };
