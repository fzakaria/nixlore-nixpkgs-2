From: "Daniel Hutzley" <endergeryt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kotlin-language-server: init at 0.7.0
Date: Fri, 27 Nov 2020 01:44:07 +0000
Message-ID: <105110.patch.d1567fd2a7ca@nixpkgs.nixlore.dev>
In-Reply-To: <105110@nixpkgs.nixlore.dev>
References: <105110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105110/commits/d1567fd2a7ca2a3893d7e607a00ed61c9a49078a
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/kotlin-language-server/default.nix  | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/kotlin-language-server/default.nix

diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
new file mode 100644
index 000000000000..934acd6299db
--- /dev/null
+++ b/pkgs/development/tools/kotlin-language-server/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchzip, makeWrapper, jre}:
+
+stdenv.mkDerivation rec {
+  pname = "kotlin-language-server";
+  version = "0.7.0";
+
+  src = fetchzip {
+    url = "https://github.com/fwcd/kotlin-language-server/releases/download/${version}/server.zip";
+    sha256 = "1nsfird6mxzi2cx6k2dlvlsn3ipdf4l1grd4iwz42y3ihm8drgpa";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    install -D $src/bin/kotlin-language-server -t $out/bin
+    cp -r $src/lib $out/lib
+
+    wrapProgram $out/bin/kotlin-language-server \
+      --prefix PATH : ${jre}/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Intelligent Kotlin support for any editor/IDE using the Language Server Protocol";
+    homepage = "https://github.com/fwcd/kotlin-language-server";
+    maintainers = with maintainers; [ enderger ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 115b23032375..7a572c5b9175 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11490,6 +11490,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
 
   khronos-ocl-icd-loader = callPackage ../development/libraries/khronos-ocl-icd-loader {  };
 
+  kotlin-language-server = callPackage ../development/tools/kotlin-language-server { };
+
   kube-aws = callPackage ../development/tools/kube-aws { };
 
   kubectx = callPackage ../development/tools/kubectx { };
