From: "nbonfils" <nils.bonfils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimlsp: init at 0.2.4
Date: Sat, 03 Oct 2020 13:35:24 +0000
Message-ID: <99474.patch.e478d6d1c2cd@nixpkgs.nixlore.dev>
In-Reply-To: <99474@nixpkgs.nixlore.dev>
References: <99474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99474/commits/e478d6d1c2cd1396155790f0c05696e25f457984
X-GitHub-Login: nature-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/nimlsp/default.nix | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/tools/misc/nimlsp/default.nix

diff --git a/pkgs/development/tools/misc/nimlsp/default.nix b/pkgs/development/tools/misc/nimlsp/default.nix
new file mode 100644
index 000000000000..97313f062a41
--- /dev/null
+++ b/pkgs/development/tools/misc/nimlsp/default.nix
@@ -0,0 +1,58 @@
+{ stdenv, fetchFromGitHub, nim, termbox, pcre }:
+
+let
+  astpatternmatching = fetchFromGitHub {
+    owner = "krux02";
+    repo = "ast-pattern-matching";
+    rev = "87f7d163421af5a4f5e5cb6da7b93278e6897e96";
+    sha256 = "19mb5bb6riia8380p5dpc3q0vwgrj958dd6p7vw8vkvwiqrzg6zq";
+  };
+
+  jsonschema = fetchFromGitHub {
+    owner = "PMunch";
+    repo = "jsonschema";
+    rev = "7b41c03e3e1a487d5a8f6b940ca8e764dc2cbabf";
+    sha256 = "1js64jqd854yjladxvnylij4rsz7212k31ks541pqrdzm6hpblbz";
+  };
+
+  nim-src = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "Nim";
+    rev = "v1.2.6";
+    sha256 = "1rybp345szlw0b6rk88f6knlshy3ykrlhbvhgav7516zbs6xfgay";
+  };
+
+in stdenv.mkDerivation rec {
+  pname = "nimlsp";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "PMunch";
+    repo = "nimlsp";
+    rev = "v${version}";
+    sha256 = "16j7avw2ki7bxc5nki4nazp737k2bd0ajpc5wrhn102c7rygmdrm";
+  };
+
+  nativeBuildInputs = [ nim ];
+  buildInputs = [ termbox pcre ];
+
+  buildPhase = ''
+    export HOME=$TMPDIR;
+    nim -p:${astpatternmatching}/src -p:${jsonschema}/src\
+      c --threads:on -d:nimcore -d:nimsuggest -d:debugCommunication\
+      -d:debugLogging -d:explicitSourcePath=${nim-src} -d:tempDir=/tmp src/nimlsp
+  '';
+
+  installPhase = ''
+    install -Dt $out/bin src/nimlsp
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Nim Language Server Protocol - nimlsp implements the Language Server Protocol";
+    homepage = "https://github.com/PMunch/nimlsp";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.pmunch ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 588c79b785d7..27cb5e55edd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9508,6 +9508,8 @@ in
 
   nrpl = callPackage ../development/tools/nrpl { };
 
+  nimlsp = callPackage ../development/tools/misc/nimlsp { };
+
   neko = callPackage ../development/compilers/neko { };
 
   nextpnr = libsForQt514.callPackage ../development/compilers/nextpnr {
