From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.stb-image: init unstable-2020-12-25
Date: Fri, 22 Apr 2022 22:21:25 +0000
Message-ID: <169862.patch.f556aab80701@nixpkgs.nixlore.dev>
In-Reply-To: <169862@nixpkgs.nixlore.dev>
References: <169862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169862/commits/f556aab8070142692fd3b6f297eb15a322787763
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/stb-image/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/stb-image/default.nix

diff --git a/pkgs/development/ocaml-modules/stb-image/default.nix b/pkgs/development/ocaml-modules/stb-image/default.nix
new file mode 100644
index 000000000000..41cc1147ffdb
--- /dev/null
+++ b/pkgs/development/ocaml-modules/stb-image/default.nix
@@ -0,0 +1,28 @@
+{ fetchFromGitHub, findlib, lib, ocaml, result, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "ocaml${ocaml.version}-stb-image";
+  version = "unstable-2020-12-25";
+
+  src = fetchFromGitHub {
+    owner = "let-def";
+    repo = "stb_image";
+    rev = "544d812e0074438a78a3e88faf6ff176198d779a";
+    sha256 = "sha256-grwZuNS8D/qPskLBJFMfsNiGVX86BTVHdTdbDbwcoko=";
+  };
+
+  nativeBuildInputs = [ ocaml findlib ];
+
+  buildInputs = [ result ];
+
+  preInstall = ''
+    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs
+  '';
+
+  meta = with lib; {
+    description = "OCaml bindings to stb_image, a public domain image loader";
+    homepage = "https://github.com/let-def/stb_image";
+    maintainers = with maintainers; [ superherointj ];
+    license = licenses.cc0;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 138cf3ca8578..7ad3e16917f4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1323,6 +1323,8 @@ let
 
     ssl = callPackage ../development/ocaml-modules/ssl { };
 
+    stb-image = callPackage ../development/ocaml-modules/stb-image { };
+
     stdcompat = callPackage ../development/ocaml-modules/stdcompat { };
 
     stdlib-shims = callPackage ../development/ocaml-modules/stdlib-shims { };
