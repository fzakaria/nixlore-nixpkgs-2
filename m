From: =?utf-8?q?R=C3=A9my_Gr=C3=BCnblatt?= <remy@grunblatt.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ns-3: delete
Date: Fri, 16 Oct 2020 22:49:30 +0000
Message-ID: <100770.patch.8ca76e073490@nixpkgs.nixlore.dev>
In-Reply-To: <100770@nixpkgs.nixlore.dev>
References: <100770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100770/commits/8ca76e073490b488d388cb3e1dde802da4d9b5de
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2103.xml    |   5 +
 .../science/networking/ns-3/default.nix       | 110 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 4 files changed, 6 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/networking/ns-3/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index fb1d50434b80..ca52cb3dcc8a 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -93,6 +93,11 @@
       <literal>kicad/default.nix</literal>.
     </para>
    </listitem>
+   <listitem>
+    <para>
+      <literal>ns-3</literal> package has been dropped as it was not maintained anymore.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
deleted file mode 100644
index 73be2a8ca6c2..000000000000
--- a/pkgs/development/libraries/science/networking/ns-3/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{ stdenv
-, fetchFromGitLab
-, python
-, wafHook
-
-# for binding generation
-, castxml ? null
-
-# can take a long time, generates > 30000 images/graphs
-, enableDoxygen ? false
-
-# e.g. "optimized" or "debug". If not set, use default one
-, build_profile ? null
-
-# --enable-examples
-, withExamples ? false
-
-# very long
-, withManual ? false, doxygen ? null, graphviz ? null, imagemagick ? null
-# for manual, tetex is used to get the eps2pdf binary
-# texlive to get latexmk. building manual still fails though
-, dia, tetex ? null, ghostscript ? null, texlive ? null
-
-# generates python bindings
-, pythonSupport ? false, ncurses ? null
-
-# All modules can be enabled by choosing 'all_modules'.
-# we include here the DCE mandatory ones
-, modules ? [ "core" "network" "internet" "point-to-point" "fd-net-device" "netanim"]
-, lib
-}:
-
-let
-  pythonEnv = python.withPackages(ps:
-    stdenv.lib.optional withManual ps.sphinx
-    ++ stdenv.lib.optionals pythonSupport (with ps;[ pybindgen pygccxml ])
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "ns-3";
-  version = "30";
-
-  src = fetchFromGitLab {
-    owner = "nsnam";
-    repo   = "ns-3-dev";
-    rev    = "ns-3.${version}";
-    sha256 = "0smdi3gglmafpc7a20hj2lbmwks3d5fpsicpn39lmm3svazw0bvp";
-  };
-
-  nativeBuildInputs = [ wafHook ];
-
-  outputs = [ "out" ] ++ lib.optional pythonSupport "py";
-
-  # ncurses is a hidden dependency of waf when checking python
-  buildInputs = lib.optionals pythonSupport [ castxml ncurses ]
-    ++ lib.optional enableDoxygen [ doxygen graphviz imagemagick ]
-    ++ lib.optional withManual [ dia tetex ghostscript texlive.combined.scheme-medium ];
-
-  propagatedBuildInputs = [ pythonEnv ];
-
-  postPatch = ''
-    patchShebangs doc/ns3_html_theme/get_version.sh
-  '';
-
-  wafConfigureFlags = with stdenv.lib; [
-      "--enable-modules=${concatStringsSep "," modules}"
-      "--with-python=${pythonEnv.interpreter}"
-  ]
-  ++ optional (build_profile != null) "--build-profile=${build_profile}"
-  ++ optional withExamples " --enable-examples "
-  ++ optional doCheck " --enable-tests "
-  ;
-
-  doCheck = true;
-
-  buildTargets = "build"
-    + lib.optionalString enableDoxygen " doxygen"
-    + lib.optionalString withManual "sphinx";
-
-  # to prevent fatal error: 'backward_warning.h' file not found
-  CXXFLAGS = "-D_GLIBCXX_PERMIT_BACKWARD_HASH";
-
-  postBuild = with stdenv.lib; let flags = concatStringsSep ";" (
-      optional enableDoxygen "./waf doxygen"
-      ++ optional withManual "./waf sphinx"
-    );
-    in "${flags}"
-  ;
-
-  postInstall = ''
-    moveToOutput "${pythonEnv.libPrefix}" "$py"
-  '';
-
-  # we need to specify the proper interpreter else ns3 can check against a
-  # different version
-  checkPhase =  ''
-    ${pythonEnv.interpreter} ./test.py --nowaf
-  '';
-
-  # strictoverflow prevents clang from discovering pyembed when bindings
-  hardeningDisable = [ "fortify" "strictoverflow"];
-
-  meta = with stdenv.lib; {
-    homepage = "http://www.nsnam.org";
-    license = licenses.gpl3;
-    description = "A discrete time event network simulator";
-    platforms = with platforms; unix;
-    maintainers = with maintainers; [ teto ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3e9cdc8e87e9..495981849bfc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -344,6 +344,7 @@ mapAliases ({
   nix-review = nixpkgs-review; # added 2019-12-22
   nmap_graphical = nmap-graphical;  # added 2017-01-19
   nologin = shadow; # added 2018-04-25
+  ns-3 = throw "ns-3 has been removed from nixpkgs, as it was unmaintained"; # added 2020-10-17
   nxproxy = nx-libs; # added 2019-02-15
   nylas-mail-bin = throw "deprecated in 2019-09-11: abandoned by upstream";
   opencascade_oce = opencascade; # added 2018-04-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c4189b831bf..89cc48053906 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26777,8 +26777,6 @@ in
 
   netlogo = callPackage ../applications/science/misc/netlogo { };
 
-  ns-3 = callPackage ../development/libraries/science/networking/ns-3 { python = python3; };
-
   root = callPackage ../applications/science/misc/root {
     python = python3;
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
