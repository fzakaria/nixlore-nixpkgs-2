From: "Egor Lappo" <elappo@stanford.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raxml-ng: init at 1.2.0
Date: Sat, 02 Sep 2023 01:57:59 +0000
Message-ID: <252870.patch.63eff29c3ab6@nixpkgs.nixlore.dev>
In-Reply-To: <252870@nixpkgs.nixlore.dev>
References: <252870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252870/commits/63eff29c3ab6240134b4d1a08baa58a72b788d49
X-GitHub-Login: EgorLappo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../science/biology/raxml-ng/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/science/biology/raxml-ng/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79cca0e7b0907..a429955f6d255 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4815,6 +4815,12 @@
     githubId = 1148549;
     name = "Eelco Dolstra";
   };
+  egorlappo = {
+    email = "egor.lappo.512@gmail.com";
+    github = "egorlappo";
+    githubId = 38843345;
+    name = "Egor Lappo";
+  };
   ehegnes = {
     email = "eric.hegnes@gmail.com";
     github = "ehegnes";
diff --git a/pkgs/applications/science/biology/raxml-ng/default.nix b/pkgs/applications/science/biology/raxml-ng/default.nix
new file mode 100644
index 0000000000000..fcc0d58564fbf
--- /dev/null
+++ b/pkgs/applications/science/biology/raxml-ng/default.nix
@@ -0,0 +1,45 @@
+{ lib, 
+  stdenv, 
+  fetchgit,
+  cmake, 
+  bison, 
+  flex, 
+  gmp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "RAxML-NG";
+  version = "1.2.0";
+
+  src = fetchgit {
+    url = "https://github.com/amkozlov/raxml-ng.git"; 
+    rev = version;
+    hash = "sha256-JoVtX4RjMw3ON9iFUzAcJqXj2LD8V3sFZTPZfOIG0iQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [bison flex gmp ];
+
+  configurePhase = ''
+    mkdir build && cd build
+    cmake ..
+  '';
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv bin/raxml-ng $out/bin
+  '';
+
+  meta = with lib; {
+    description = "A phylogenetic tree inference tool which uses maximum-likelihood (ML) optimality criterion.";
+    license = licenses.gpl3;
+    homepage = "https://github.com/amkozlov/raxml-ng";
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    maintainers = [ maintainers.egorlappo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8453e42e0066f..a378e3aa909f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39253,6 +39253,8 @@ with pkgs;
 
   raxml-mpi = raxml.override { useMpi = true; };
 
+  raxml-ng = callPackage ../applications/science/biology/raxml-ng { };
+
   sambamba = callPackage ../applications/science/biology/sambamba { };
 
   samblaster = callPackage ../applications/science/biology/samblaster { };
