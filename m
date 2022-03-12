From: "Jason Pickens" <jasonpickensnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add darwin support
Date: Sat, 12 Mar 2022 22:55:28 +0000
Message-ID: <163915.patch.482d10726c94@nixpkgs.nixlore.dev>
In-Reply-To: <163915@nixpkgs.nixlore.dev>
References: <163915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163915/commits/482d10726c94a515091f1f1e87db8abccd8ece0e
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/darwin.nix     | 25 ++++++++++++++++++
 pkgs/games/steam/default.nix    |  5 ++--
 pkgs/games/steam/linux.nix      | 43 +++++++++++++++++++++++++++++++
 pkgs/games/steam/steam.nix      | 45 ++++-----------------------------
 pkgs/top-level/all-packages.nix |  2 +-
 5 files changed, 77 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/games/steam/darwin.nix
 create mode 100644 pkgs/games/steam/linux.nix

diff --git a/pkgs/games/steam/darwin.nix b/pkgs/games/steam/darwin.nix
new file mode 100644
index 000000000000..176b856ccb80
--- /dev/null
+++ b/pkgs/games/steam/darwin.nix
@@ -0,0 +1,25 @@
+{ fetchurl, lib, meta, pname, stdenvNoCC, undmg, version }:
+
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://cdn.akamai.steamstatic.com/client/installer/steam.dmg";
+    sha256 = "0pja22z5vbf3v7gmb0l1mjqv9dliz0qiq9ss7w5m1114fzvq39gk";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    mkdir -p "$out/Applications"
+    cp -r "Steam.app" "$out/Applications"
+  '';
+
+  meta = meta // {
+    platforms = [ "x86_64-darwin" ];
+    maintainers = with lib.maintainers; [ steinybot ];
+  };
+
+  passthru.run = throw "steam-run is not supported on Darwin.";
+}
diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
index 430a2b3a67de..d7a97468f471 100644
--- a/pkgs/games/steam/default.nix
+++ b/pkgs/games/steam/default.nix
@@ -6,11 +6,12 @@
 let
   steamPackagesFun = self: let
     inherit (self) callPackage;
-  in {
+  in rec {
     steamArch = if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
                 else if stdenv.hostPlatform.system == "i686-linux" then "i386"
                 else throw "Unsupported platform: ${stdenv.hostPlatform.system}";
 
+    steam-main = if stdenv.isLinux then steam-fhsenv else steam;
     steam-runtime = callPackage ./runtime.nix { };
     steam-runtime-wrapped = callPackage ./runtime-wrapped.nix { };
     steam = callPackage ./steam.nix { };
@@ -29,7 +30,7 @@ let
     selfBuildHost = pkgsBuildHost.${steamPackagesAttr};
     selfBuildTarget = pkgsBuildTarget.${steamPackagesAttr};
     selfHostHost = pkgsHostHost.${steamPackagesAttr};
-    selfTargetTarget = pkgsTargetTarget.${steamPackagesAttr};
+    selfTargetTarget = pkgsTargetTarget.${steamPackagesAttr} or {};
   };
   keep = self: { };
   extra = spliced0: { };
diff --git a/pkgs/games/steam/linux.nix b/pkgs/games/steam/linux.nix
new file mode 100644
index 000000000000..e904b404dd12
--- /dev/null
+++ b/pkgs/games/steam/linux.nix
@@ -0,0 +1,43 @@
+{ lib, stdenv, fetchurl, runtimeShell, traceDeps ? false, bash, pname, version, meta }:
+
+let
+  traceLog = "/tmp/steam-trace-dependencies.log";
+
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    # use archive url so the tarball doesn't 404 on a new release
+    url = "https://repo.steampowered.com/steam/archive/stable/steam_${version}.tar.gz";
+    sha256 = "sha256-sO07g3j1Qejato2LWJ2FrW3AzfMCcBz46HEw7aKxojQ=";
+  };
+
+  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+
+  postInstall = ''
+    rm $out/bin/steamdeps
+    ${lib.optionalString traceDeps ''
+      cat > $out/bin/steamdeps <<EOF
+      #!${runtimeShell}
+      echo \$1 >> ${traceLog}
+      cat \$1 >> ${traceLog}
+      echo >> ${traceLog}
+      EOF
+      chmod +x $out/bin/steamdeps
+    ''}
+
+    # install udev rules
+    mkdir -p $out/etc/udev/rules.d/
+    cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
+    substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
+      --replace "/bin/sh" "${bash}/bin/bash"
+
+    # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
+    rm $out/share/applications/steam.desktop
+    sed -e 's,/usr/bin/steam,steam,g' steam.desktop > $out/share/applications/steam.desktop
+  '';
+
+  meta = with lib; meta // {
+    maintainers = with maintainers; [ jagajaga jonringer ];
+  };
+}
diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 88e2473801a0..38f80b88e290 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -1,48 +1,13 @@
-{ lib, stdenv, fetchurl, runtimeShell, traceDeps ? false, bash }:
+{ callPackage, lib, stdenv }:
 
 let
-  traceLog = "/tmp/steam-trace-dependencies.log";
+  package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;
+in callPackage package {
   version = "1.0.0.74";
-
-in stdenv.mkDerivation {
   pname = "steam-original";
-  inherit version;
-
-  src = fetchurl {
-    # use archive url so the tarball doesn't 404 on a new release
-    url = "https://repo.steampowered.com/steam/archive/stable/steam_${version}.tar.gz";
-    sha256 = "sha256-sO07g3j1Qejato2LWJ2FrW3AzfMCcBz46HEw7aKxojQ=";
-  };
-
-  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
-
-  postInstall = ''
-    rm $out/bin/steamdeps
-    ${lib.optionalString traceDeps ''
-      cat > $out/bin/steamdeps <<EOF
-      #!${runtimeShell}
-      echo \$1 >> ${traceLog}
-      cat \$1 >> ${traceLog}
-      echo >> ${traceLog}
-      EOF
-      chmod +x $out/bin/steamdeps
-    ''}
-
-    # install udev rules
-    mkdir -p $out/etc/udev/rules.d/
-    cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
-    substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
-      --replace "/bin/sh" "${bash}/bin/bash"
-
-    # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
-    rm $out/share/applications/steam.desktop
-    sed -e 's,/usr/bin/steam,steam,g' steam.desktop > $out/share/applications/steam.desktop
-  '';
-
-  meta = with lib; {
+  meta = {
     description = "A digital distribution platform";
     homepage = "https://store.steampowered.com/";
-    license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ jagajaga jonringer ];
+    license = lib.licenses.unfreeRedistributable;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14b813124822..4a34a486929f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31547,7 +31547,7 @@ with pkgs;
     buildFHSUserEnv = buildFHSUserEnvBubblewrap;
   });
 
-  steam = steamPackages.steam-fhsenv;
+  steam = steamPackages.steam-main;
 
   steam-run = steam.run;
 
