From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] ocamlPackages.resto-cohttp-client: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:21 +0000
Message-ID: <129522.patch.03d569f98bd2@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/03d569f98bd29c45e891411f19ccf67b8b89a7c9
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/resto/cohttp-client.nix     | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/cohttp-client.nix

diff --git a/pkgs/development/ocaml-modules/resto/cohttp-client.nix b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
new file mode 100644
index 000000000000..b43a14a33c3d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildDunePackage
+, resto
+, resto-directory
+, resto-cohttp
+, resto-cohttp-self-serving-client
+, resto-cohttp-server
+, ezresto-directory
+, uri
+, cohttp-lwt
+, lwt
+}:
+
+buildDunePackage {
+  pname = "resto-cohttp-client";
+  inherit (resto) src version meta useDune2 doCheck;
+
+  propagatedBuildInputs = [
+    uri
+    resto-cohttp
+    cohttp-lwt
+    lwt
+  ];
+
+  checkInputs = [
+    resto-cohttp-server
+    ezresto-directory
+    # resto-cohttp-self-serving-client
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a717a73eda84..87284df1424e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1165,6 +1165,7 @@ let
     resto = callPackage ../development/ocaml-modules/resto { };
     resto-acl = callPackage ../development/ocaml-modules/resto/acl.nix { };
     resto-cohttp = callPackage ../development/ocaml-modules/resto/cohttp.nix { };
+    resto-cohttp-client = callPackage ../development/ocaml-modules/resto/cohttp-client.nix { };
     resto-cohttp-server = callPackage ../development/ocaml-modules/resto/cohttp-server.nix { };
     resto-directory = callPackage ../development/ocaml-modules/resto/directory.nix { };
     resto-json = callPackage ../development/ocaml-modules/resto/json.nix { };
