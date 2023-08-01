From: "Guilherme Ramos Costa Paixao" <guircp@usp.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lexbor: init at 2.2.0
Date: Tue, 01 Aug 2023 17:55:39 +0000
Message-ID: <246613.patch.a37831e60778@nixpkgs.nixlore.dev>
In-Reply-To: <246613@nixpkgs.nixlore.dev>
References: <246613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246613/commits/a37831e607786550428d710dbdd2e32f73114b73
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lexbor/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/lexbor/default.nix

diff --git a/pkgs/development/libraries/lexbor/default.nix b/pkgs/development/libraries/lexbor/default.nix
new file mode 100644
index 000000000000..5330cc42e0b3
--- /dev/null
+++ b/pkgs/development/libraries/lexbor/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "lexbor";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "lexbor";
+    repo = "lexbor";
+    rev = "v${version}";
+    sha256 = "BgTl932gEbE6qCzKQHNaTPwj70gD/DFh4sbQWAkm8fk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildPhase = ''
+    cmake . -DLEXBOR_BUILD_TESTS=ON -DLEXBOR_BUILD_EXAMPLES=ON
+    make
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    make test
+  '';
+
+  meta = with lib; {
+    description = "Lexbor is development of an open source HTML Renderer library.";
+    homepage = "https://lexbor.com/";
+    license = licenses.apsl20;
+    maintainers = with maintainers; [ gp2112 ];
+    platforms = platforms.x86_64;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6ce25e7274f..db2aab097249 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5652,6 +5652,8 @@ with pkgs;
 
   lexicon = callPackage ../tools/admin/lexicon { };
 
+  lexbor = callPackage ../development/libraries/lexbor { };
+
   lenpaste = callPackage ../servers/lenpaste { };
 
   lief = callPackage ../development/libraries/lief {
