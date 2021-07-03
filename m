From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam-book: init at "latest"
Date: Sat, 03 Jul 2021 21:06:08 +0000
Message-ID: <129176.patch.4893de562537@nixpkgs.nixlore.dev>
In-Reply-To: <129176@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176/commits/4893de562537b6ed10a4c85d12edfe894d04e0f6
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latest was released on 2022/01/29

beam-book: specify which file's shebangs to patch

beam-book: only single output under $out
---
 pkgs/tools/misc/beam-book/default.nix       | 74 +++++++++++++++++++++
 pkgs/tools/misc/beam-book/remove-wget.patch | 12 ++++
 pkgs/top-level/all-packages.nix             |  4 ++
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/tools/misc/beam-book/default.nix
 create mode 100644 pkgs/tools/misc/beam-book/remove-wget.patch

diff --git a/pkgs/tools/misc/beam-book/default.nix b/pkgs/tools/misc/beam-book/default.nix
new file mode 100644
index 000000000000..9ad48e9b154f
--- /dev/null
+++ b/pkgs/tools/misc/beam-book/default.nix
@@ -0,0 +1,74 @@
+{ lib, stdenv
+, fetchFromGitHub
+, asciidoctor, ditaa, graphviz
+, gitMinimal
+, erlang
+, jdk
+, rsync
+, rouge
+}:
+
+stdenv.mkDerivation rec {
+  pname = "the-beam-book";
+  version = "latest";
+
+  src = fetchFromGitHub {
+    owner = "happi";
+    repo = "theBeamBook";
+    rev = version;
+    sha256 = "18jfxx6n8d13fhxgfv4978iwdf73gazh8j013dw0ygpdl1v6gk6b";
+    leaveDotGit = true;
+  };
+
+  postUnpack = ''
+    cp ${erlang.src}/lib/compiler/src/genop.tab $sourceRoot/
+  '';
+
+  sourceRoot = "source";
+
+  patches = [
+    # Cannot call wget in build environment. File is fetched during unpackPhase
+    ./remove-wget.patch
+  ];
+
+  postPatch = ''
+    patchShebangs ./bin/gitlog.sh
+  '';
+
+  dontConfigure = true;
+
+  preBuild = ''
+    mkdir -p $sourceRoot/chapters
+  '';
+
+  nativeBuildInputs = [
+    asciidoctor
+    # asciidoctor: FAILED: 'asciidoctor-diagram' could not be loaded
+    ditaa
+    graphviz
+    rouge
+    erlang
+    jdk
+    gitMinimal
+    rsync
+  ];
+
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beam-book
+    cp -r site/* $out/
+    cp -r beam-book.pdf $out/share/beam-book/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/happi/theBeamBook";
+    license = licenses.cc-by-40;
+    description = "A description of the Erlang Runtime System ERTS and the virtual Machine BEAM";
+    maintainers = with maintainers; [ KarlJoad ];
+  };
+}
diff --git a/pkgs/tools/misc/beam-book/remove-wget.patch b/pkgs/tools/misc/beam-book/remove-wget.patch
new file mode 100644
index 000000000000..fcec47335585
--- /dev/null
+++ b/pkgs/tools/misc/beam-book/remove-wget.patch
@@ -0,0 +1,12 @@
+--- a/Makefile	1969-12-31 18:00:01.000000000 -0600
++++ b/Makefile.fix	2021-07-02 21:45:39.916118702 -0500
+@@ -20,8 +20,7 @@
+ 	erl -pa code/book/ebin/ -noshell -s generate_op_doc from_shell genop.tab chapters/opcodes_doc.asciidoc
+ 
+ genop.tab:
+-	wget -O genop.tab https://raw.githubusercontent.com/erlang/otp/master/lib/compiler/src/genop.tab
+-	touch $@
++	touch genop.tab 
+ 
+ clean:
+ 	find site -type f -name '.[^gitignore]*' -delete
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87d014c2b865..ee765ebbc235 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2568,6 +2568,10 @@ with pkgs;
 
   beats = callPackage ../tools/misc/beats { };
 
+  beam-book = callPackage ../tools/misc/beam-book {
+    inherit (rubyPackages) rouge;
+  };
+
   beauty-line-icon-theme = callPackage ../data/icons/beauty-line-icon-theme {
     inherit (plasma5Packages) breeze-icons;
   };
