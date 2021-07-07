From: "Tejas Agarwal" <tejasagarwalbly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added nat and tejasag in maintainers
Date: Wed, 07 Jul 2021 12:45:43 +0000
Message-ID: <129535.patch.5193632430e4@nixpkgs.nixlore.dev>
In-Reply-To: <129535@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535/commits/5193632430e43a2dff5319acc5c8f839000acfd3
X-GitHub-Login: tejasag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  6 ++++++
 pkgs/tools/misc/nat/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/nat/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 162f9d1b4c91..c4b2f6a471ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12036,4 +12036,10 @@
     github = "zupo";
     githubId = 311580;
   };
+  tejasag = {
+    name = "Tejas Agarwal";
+    email = "tejas.agarwal.bly@gmail.com";
+    github = "tejasag";
+    githubId = "67542663";
+  };
 }
diff --git a/pkgs/tools/misc/nat/default.nix b/pkgs/tools/misc/nat/default.nix
new file mode 100644
index 000000000000..9cc8ef968dca
--- /dev/null
+++ b/pkgs/tools/misc/nat/default.nix
@@ -0,0 +1,22 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nat";
+  version = "2.1.14";
+
+  src = fetchFromGitHub {
+    owner = "willdoescode";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256:0629nfcf43pzkx1rp6k1nr5sdpsjsgrs21f8yc7g20kxlnppc7z3";
+  };
+
+  cargoSha256 = "sha256:1kzsh8c1q51bfvpq13a1i74ss9yms4zjw8gxx2fggj69xhpy3pkg";
+
+  meta = with lib; {
+    description = "`ls` alternative with useful info and a splash of color art";
+    homepage = "https://github.com/willdoescode/nat";
+    license = licenses.mit;
+    maintainers = [ maintainers.tejasag ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0b60596998..49723c6dd932 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32208,4 +32208,6 @@ in
   zthrottle = callPackage ../tools/misc/zthrottle { };
 
   zktree = callPackage ../applications/misc/zktree {};
+
+  nat = callPackage ../tools/misc/nat { };
 }
