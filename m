From: "plumpmath@gmail.com" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/33] nbb: init at 0.5.103
Date: Wed, 18 May 2022 03:20:12 +0000
Message-ID: <173452.patch.0736effd973f@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/0736effd973f50a682c77e31b979c60de8210567
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../interpreters/clojure/nbb/default.nix      | 88 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/interpreters/clojure/nbb/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6d8ac1d16a28..e41671af7dd0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10131,6 +10131,12 @@
     githubId = 358550;
     name = "Philip Lykke Carlsen";
   };
+  PlumpMath = {
+    email = "plumpmath@hotmail.com";
+    github = "PlumpMath";
+    githubId = 1218365;
+    name = "Lee Jong Hoon";
+  };
   plumps = {
     email = "maks.bronsky@web.de";
     github = "plumps";
diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
new file mode 100644
index 000000000000..374f7396a906
--- /dev/null
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -0,0 +1,88 @@
+{ lib
+, stdenv
+, fetchurl
+, babashka
+, cacert
+, clojure
+, git
+, jdk
+, nbb
+, nodejs
+, fetchFromGitHub
+, makeWrapper
+, runCommand }:
+
+stdenv.mkDerivation rec {
+  pname = "nbb";
+  version = "0.5.103";
+
+  src = fetchFromGitHub {
+    owner = "babashka";
+    repo = pname;
+    rev = "release_v${version}";
+    sha256 = "2H+mDleLp3PQCByRDJtSnuBf7dRhnZAUBOdQ/vHsYgE=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ babashka cacert git jdk nodejs ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    mkdir -p .m2
+    substituteInPlace deps.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
+    substituteInPlace bb.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export DEPS_CLJ_TOOLS_DIR=${clojure}
+    export DEPS_CLJ_TOOLS_VERSION=${clojure.version}
+    mkdir .cpcache .gitlibs
+    export GITLIBS=.gitlibs
+    export CLJ_CACHE=.cpcache
+
+    mkdir -pv $out/bin
+    bb release
+    cp -rf ./* $out/
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper '${nodejs}/bin/node' "$out/bin/nbb" \
+    --add-flags "$out/lib/node_modules/nbb/lib/nbb_main.js"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/nbb --help > /dev/null
+  '';
+
+  passthru.tests = {
+    simple = runCommand "${pname}-test" {} ''
+      [ $(${nbb}/bin/nbb -e '(+ 1 2)') = '3' ]
+      touch $out
+    '';
+  };
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Not babashka. Node.js babashka!? Ad-hoc CLJS scripting on Node.js.";
+    homepage = "https://github.com/babashka/nbb";
+    license = licenses.epl10;
+    maintainers = with maintainers; [
+      PlumpMath
+    ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0e8501e81a8..3a1e6c678f50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14360,6 +14360,8 @@ with pkgs;
 
   ngn-k = callPackage ../development/interpreters/ngn-k { };
 
+  nbb = callPackage ../development/interpreters/clojure/nbb { };
+
   obb = callPackage ../development/interpreters/clojure/obb.nix { };
 
   octave = callPackage ../development/interpreters/octave {
