From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] ocamlPackages.resto: init at 0.6.1
Date: Wed, 07 Jul 2021 09:16:13 +0000
Message-ID: <129522.patch.f79e9c7ef407@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/f79e9c7ef4079e4ef52a8e3b8764c648c58bab35
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/resto/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/resto/default.nix

diff --git a/pkgs/development/ocaml-modules/resto/default.nix b/pkgs/development/ocaml-modules/resto/default.nix
new file mode 100644
index 000000000000..5c1e233b459c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/resto/default.nix
@@ -0,0 +1,36 @@
+{ lib, fetchFromGitLab, buildDunePackage, uri, json-data-encoding, json-data-encoding-bson, ezjsonm, lwt }:
+
+buildDunePackage rec {
+  pname = "resto";
+  version = "0.6.1";
+  src = fetchFromGitLab {
+    owner = "nomadic-labs";
+    repo = "resto";
+    rev = "v${version}";
+    sha256 = "13h3zga7h2jhgbyda1q53szbpxcz3vvy3c51mlqk3jh9jq2wrn87";
+  };
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [
+    uri
+  ];
+
+  checkInputs = [
+    json-data-encoding
+    json-data-encoding-bson
+    ezjsonm
+    lwt
+    # resto-directory
+  ];
+
+  # resto has infinite recursion in their tests
+  doCheck = false;
+
+  meta = {
+    description = "A minimal OCaml library for type-safe HTTP/JSON RPCs";
+    homepage = "https://gitlab.com/nomadic-labs/resto";
+    license = lib.licenses.mit;
+    maintainers = lib.maintainers.ulrikstrid;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 31ef92e42048..cbe4a89f17a1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1159,6 +1159,8 @@ let
 
     reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });
 
+    resto = callPackage ../development/ocaml-modules/resto { };
+
     rope = callPackage ../development/ocaml-modules/rope { };
 
     routes = callPackage ../development/ocaml-modules/routes { };
