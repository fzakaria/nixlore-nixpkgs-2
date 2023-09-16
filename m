From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uxn: migrate to by-name
Date: Sat, 16 Sep 2023 15:10:17 +0000
Message-ID: <255493.patch.e237abc28bcf@nixpkgs.nixlore.dev>
In-Reply-To: <255493@nixpkgs.nixlore.dev>
References: <255493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255493/commits/e237abc28bcffdfdb732934a0c74fe94fdad72ea
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/uxn/default.nix | 73 ---------------------
 pkgs/by-name/ux/uxn/package.nix             | 73 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/emulators/uxn/default.nix
 create mode 100644 pkgs/by-name/ux/uxn/package.nix

diff --git a/pkgs/applications/emulators/uxn/default.nix b/pkgs/applications/emulators/uxn/default.nix
deleted file mode 100644
index 303e073595d7..000000000000
--- a/pkgs/applications/emulators/uxn/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, SDL2
-, unstableGitUpdater
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "uxn";
-  version = "unstable-2023-08-30";
-
-  src = fetchFromSourcehut {
-    owner = "~rabbits";
-    repo = "uxn";
-    rev = "cfd29ac5119e5b270d5f3e3e9e29d020dadef8d3";
-    hash = "sha256-0fE9M+IEKTBG0WLKEbXG1kAJv19TrQWTFMjedOyX8N0=";
-  };
-
-  outputs = [ "out" "projects" ];
-
-  nativeBuildInputs = [
-    SDL2
-  ];
-
-  buildInputs = [
-    SDL2
-  ];
-
-  strictDeps = true;
-
-  postPatch = ''
-    patchShebangs build.sh
-    substituteInPlace build.sh \
-      --replace "-L/usr/local/lib " "" \
-      --replace "\$(brew --prefix)/lib/libSDL2.a " ""
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    ./build.sh --no-run
-
-    runHook postBuild
-  '';
-
-  # ./build.sh --install is meant to install in $HOME, therefore not useful for
-  # package maintainers
-  installPhase = ''
-    runHook preInstall
-
-    install -d $out/bin/
-    cp bin/uxnasm bin/uxncli bin/uxnemu $out/bin/
-    install -d $projects/share/uxn/
-    cp -r projects $projects/share/uxn/
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://wiki.xxiivv.com/site/uxn.html";
-    description = "An assembler and emulator for the Uxn stack machine";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    mainProgram = "uxnemu";
-    inherit (SDL2.meta) platforms;
-    # ofborg complains about an error trying to link inexistent SDL2 library
-    # For full logs, run:
-    # 'nix log /nix/store/bmyhh0lpifl9swvkpflqldv43vcrgci1-uxn-unstable-2023-08-10.drv'.
-    broken = stdenv.isDarwin;
-  };
-})
diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
new file mode 100644
index 000000000000..303e073595d7
--- /dev/null
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, SDL2
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uxn";
+  version = "unstable-2023-08-30";
+
+  src = fetchFromSourcehut {
+    owner = "~rabbits";
+    repo = "uxn";
+    rev = "cfd29ac5119e5b270d5f3e3e9e29d020dadef8d3";
+    hash = "sha256-0fE9M+IEKTBG0WLKEbXG1kAJv19TrQWTFMjedOyX8N0=";
+  };
+
+  outputs = [ "out" "projects" ];
+
+  nativeBuildInputs = [
+    SDL2
+  ];
+
+  buildInputs = [
+    SDL2
+  ];
+
+  strictDeps = true;
+
+  postPatch = ''
+    patchShebangs build.sh
+    substituteInPlace build.sh \
+      --replace "-L/usr/local/lib " "" \
+      --replace "\$(brew --prefix)/lib/libSDL2.a " ""
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./build.sh --no-run
+
+    runHook postBuild
+  '';
+
+  # ./build.sh --install is meant to install in $HOME, therefore not useful for
+  # package maintainers
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/bin/
+    cp bin/uxnasm bin/uxncli bin/uxnemu $out/bin/
+    install -d $projects/share/uxn/
+    cp -r projects $projects/share/uxn/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://wiki.xxiivv.com/site/uxn.html";
+    description = "An assembler and emulator for the Uxn stack machine";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    mainProgram = "uxnemu";
+    inherit (SDL2.meta) platforms;
+    # ofborg complains about an error trying to link inexistent SDL2 library
+    # For full logs, run:
+    # 'nix log /nix/store/bmyhh0lpifl9swvkpflqldv43vcrgci1-uxn-unstable-2023-08-10.drv'.
+    broken = stdenv.isDarwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 853156695339..b85d549de5e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2780,8 +2780,6 @@ with pkgs;
 
   uae = callPackage ../applications/emulators/uae { };
 
-  uxn = callPackage ../applications/emulators/uxn { };
-
   vbam = callPackage ../applications/emulators/vbam { };
 
   vice = callPackage ../applications/emulators/vice { };
