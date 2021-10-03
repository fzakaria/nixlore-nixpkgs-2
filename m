From: "Ivan" <ivan.d.balashov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] added elementum kodi addon with patched binaries
Date: Sun, 03 Oct 2021 15:20:50 +0000
Message-ID: <140386.patch.bc29b86942fa@nixpkgs.nixlore.dev>
In-Reply-To: <140386@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386/commits/bc29b86942fa481967571c55a1ac9bb109e952dc
X-GitHub-Login: almostnobody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi-packages/elementum/default.nix | 61 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/video/kodi-packages/elementum/default.nix

diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
new file mode 100644
index 000000000000..3f8c313de90d
--- /dev/null
+++ b/pkgs/applications/video/kodi-packages/elementum/default.nix
@@ -0,0 +1,61 @@
+{ stdenv, lib, pkgs, autoPatchelfHook, buildKodiAddon, ... }:
+let
+  addonDir = "/share/kodi/addons";
+  python = pkgs.kodi.pythonPackages.python.withPackages (p: with p; [ flake8 ]);
+  os = "${stdenv.hostPlatform.system}";
+  osname = {
+    x86_64-linux = "linux_x64";
+    x86_64-darwin = "darwin_x64";
+    i686-linux = "linux_x86";
+    armv7l-linux = "linux_armv7";
+    aarch64-linux = "linux_arm64";
+  }."${os}" or (throw "Unsupported system: ${os}");
+  hash = {
+    x86_64-linux = "sha256-lmaDBKX0zkMVHnKyH6RPBd1TKINoO3guD15v7OoX094=";
+    x86_64-darwin = "sha256-yw3HZdWB+Cm+uUhURWnM5PVKBajAcM/9EiAX+q/aE2Q=";
+    i686-linux = "sha256-D9ahCGwOmPi6hCD1k98pN1EyaiX7msgGnA8sc6VAcmo=";
+    armv7l-linux = "sha256-FIM1YmVg/S65HZOD4qZp3Qv21YsmALMu5jpH3w1x8h0=";
+    aarch64-linux = "sha256-heIjCEjADD9Jj2igcXWO9rizopql6b2d8ycdAo/cQ4k=";
+  }."${os}" or (throw "Unsupported system: ${os}");
+
+in
+buildKodiAddon rec {
+  pname = "elementum";
+  namespace = "plugin.video.elementum";
+  version = "0.1.83";
+
+  src = pkgs.fetchurl {
+    url = "https://github.com/elgatito/plugin.video.elementum/releases/download/v${version}/plugin.video.elementum-${version}.${osname}.zip";
+    sha256 = hash;
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    python
+    pkgs.unzip
+  ];
+  buildInputs = with pkgs; [
+    stdenv.cc.cc.lib
+  ];
+
+  patchPhase = ''
+    rm Makefile
+  '';
+
+  buildPHase = ":";
+
+  installPhase = ''
+    mkdir -p $out${addonDir}/${namespace}/
+    cp -r ./ $out${addonDir}/${namespace}/
+  '';
+
+  propagatedBuildInputs = [
+  ];
+
+  meta = with lib; {
+    homepage = "https://elementumorg.github.io/";
+    description = "Elementum addon is an addon for Kodi, that manages your virtual library, syncs with your Trakt account .";
+    license = licenses.gpl2;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index a0ff13248085..998027cbd8aa 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -68,6 +68,8 @@ let self = rec {
     snes = callPackage ../applications/video/kodi-packages/controllers { controller = "snes"; };
   };
 
+  elementum = callPackage ../applications/video/kodi-packages/elementum { };
+
   jellyfin = callPackage ../applications/video/kodi-packages/jellyfin { };
 
   joystick = callPackage ../applications/video/kodi-packages/joystick { };
