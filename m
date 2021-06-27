From: "Richard Pospesel" <richard@blueprintforfreespeech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ricochet-refresh: init at 3.0.10
Date: Sun, 27 Jun 2021 16:57:46 +0000
Message-ID: <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
In-Reply-To: <128440@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440/commits/3d540f82930d2dbbae9cfe8b2e71604affe97152
X-GitHub-Login: morganava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 maintainers/team-list.nix                     |  7 ++
 .../ricochet-refresh/default.nix              | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 96 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e1efa65be99..501844f8e171 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9052,6 +9052,12 @@
     github = "ribose-jeffreylau";
     githubId = 2649467;
   };
+  richard-blueprint = {
+    name = "Richard Pospesel";
+    email = "richard@blueprintforfreespeech.net";
+    github = "pospeselr";
+    githubId = 2148104;
+  };
   richardipsum = {
     email = "richardipsum@fastmail.co.uk";
     github = "richardipsum";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 385f16ce1ece..005ca748b0a9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -41,6 +41,13 @@ with lib.maintainers; {
     scope = "Maintain BEAM-related packages and modules.";
   };
 
+  blueprint-freespeech = {
+    members = [
+      richard-blueprint
+    ];
+    scope = "Maintain ricochet-refresh";
+  };
+
   cinnamon = {
     members = [
       mkg20001
diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
new file mode 100644
index 000000000000..dd6bc15241bb
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
@@ -0,0 +1,81 @@
+{ makeDesktopItem
+, copyDesktopItems
+, lib
+, stdenv
+, fetchurl
+, fontconfig
+, freetype
+, libxcb
+, libxkbcommon
+, xorg
+}:
+
+let
+  rpath = lib.makeLibraryPath [
+    fontconfig
+    freetype
+    libxcb
+    libxkbcommon
+    stdenv.cc.cc.lib
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
+    xorg.xcbutilwm
+    xorg.libX11
+    xorg.libXext
+  ];
+
+in stdenv.mkDerivation rec {
+  pname = "ricochet-refresh";
+  version = "3.0.10";
+
+  # stripping breaks if rpath is set to a longer value using patchelf prior
+  # see: https://github.com/NixOS/patchelf/issues/10
+  dontStrip = true;
+
+  src = fetchurl {
+    url = "https://github.com/blueprint-freespeech/ricochet-refresh/releases/download/v${version}-release/ricochet-refresh-${version}-linux-x86_64.tar.gz";
+    sha256 = "32eca517e0d20e5b427c6d9beafa4f18373b7417907c89e01beebe3934caf32e";
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ricochet-refresh";
+      exec = "ricochet-refresh";
+      icon = "ricochet-refresh";
+      desktopName = "Ricochet Refresh";
+      genericName = "Ricochet Refresh";
+      categories = "Network;InstantMessaging;";
+    })
+  ];
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  unpackPhase = ''
+    echo "unpacking $src..."
+    tar -xvf $src
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/pixmaps
+    mv ricochet-refresh/ricochet-refresh.png $out/share/pixmaps/ricochet-refresh.png
+    mv ricochet-refresh $out/bin
+
+    pushd $out/bin
+    for file in ricochet-refresh tor; do
+      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} --set-rpath ${rpath} $file
+    done
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Private, anonymous, and metadata resistant instant messaging using Tor onion services";
+    homepage = "https://www.ricochetrefresh.net";
+    license = licenses.bsd3;
+    platforms = [ "x86_64-linux" ];
+    maintainers = teams.blueprint-freespeech.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 479e2359184b..d3591149f59d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27133,6 +27133,8 @@ with pkgs;
 
   ricochet = libsForQt5.callPackage ../applications/networking/instant-messengers/ricochet { };
 
+  ricochet-refresh = callPackage ../applications/networking/instant-messengers/ricochet-refresh { };
+
   ries = callPackage ../applications/science/math/ries { };
 
   ripcord = qt5.callPackage ../applications/networking/instant-messengers/ripcord { };
