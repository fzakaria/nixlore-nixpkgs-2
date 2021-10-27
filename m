From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.gluten-lwt-unix: init 0.2.1
Date: Wed, 27 Oct 2021 11:15:51 +0000
Message-ID: <143129.patch.8d3147be36a0@nixpkgs.nixlore.dev>
In-Reply-To: <143129@nixpkgs.nixlore.dev>
References: <143129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129/commits/8d3147be36a0fc912d487d4ef7faf89418f10e55
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/gluten/lwt-unix.nix           | 17 +++++++++++++++++
 pkgs/top-level/ocaml-packages.nix               |  1 +
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/gluten/lwt-unix.nix

diff --git a/pkgs/development/ocaml-modules/gluten/lwt-unix.nix b/pkgs/development/ocaml-modules/gluten/lwt-unix.nix
new file mode 100644
index 000000000000..f3986b051355
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gluten/lwt-unix.nix
@@ -0,0 +1,17 @@
+{ buildDunePackage
+, faraday-lwt-unix
+, gluten
+, gluten-lwt
+, lwt_ssl
+}:
+
+buildDunePackage rec {
+  pname = "gluten-lwt-unix";
+  inherit (gluten) doCheck meta src useDune2 version;
+
+  propagatedBuildInputs = [
+    faraday-lwt-unix
+    gluten-lwt
+    lwt_ssl
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8018e30b21cc..c6bf7c9dfb81 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -421,6 +421,7 @@ let
 
     gluten = callPackage ../development/ocaml-modules/gluten { };
     gluten-lwt = callPackage ../development/ocaml-modules/gluten/lwt.nix { };
+    gluten-lwt-unix = callPackage ../development/ocaml-modules/gluten/lwt-unix.nix { };
 
     gmap = callPackage ../development/ocaml-modules/gmap { };
 
