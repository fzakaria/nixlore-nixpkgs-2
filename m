From: "Bernhard Specht" <bernhard@specht.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticktick: init at 1.0.40
Date: Sat, 17 Dec 2022 10:42:01 +0000
Message-ID: <206518.patch.2cd7498380f7@nixpkgs.nixlore.dev>
In-Reply-To: <206518@nixpkgs.nixlore.dev>
References: <206518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206518/commits/2cd7498380f7719c61bc64f4c82cce82d27d296a
X-GitHub-Login: spebern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ++
 pkgs/applications/misc/ticktick/default.nix | 77 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/misc/ticktick/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5ef20edab1af..a489f0480d90 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16208,4 +16208,10 @@
     github = "ziguana";
     githubId = 45833444;
   };
+  spebern = {
+    name = "spebern";
+    email = "sp33cht@googlemail.com";
+    github = "spebern";
+    githubId = 7761511;
+  };
 }
diff --git a/pkgs/applications/misc/ticktick/default.nix b/pkgs/applications/misc/ticktick/default.nix
new file mode 100644
index 000000000000..0eb6036e42b2
--- /dev/null
+++ b/pkgs/applications/misc/ticktick/default.nix
@@ -0,0 +1,77 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, wrapGAppsHook
+, dpkg
+, alsa-lib
+, atk
+, cairo
+, cups
+, glib
+, nss
+, mesa
+, systemd
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.0.40";
+  name = "ticktick-${version}";
+
+  src = fetchurl {
+    url = "https://appest-public.s3.amazonaws.com/download/linux/linux_deb_x64/ticktick-${version}-amd64.deb";
+    sha256 = "sha256-9WltRL7DimSYqM7gaENc7OqVuoir6+pi2KxskgJdB0g=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapGApps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    wrapGAppsHook
+  ];
+
+  runtimeDependencies = [
+    (lib.getLib systemd)
+  ];
+
+  buildInputs = [
+    alsa-lib
+    atk
+    cups
+    glib
+    mesa # for libgbm
+    nss
+    systemd
+  ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp -R "opt" "$out"
+    cp -R "usr/share" "$out/share"
+    chmod -R g-w "$out"
+
+    ln -s $out/opt/TickTick/ticktick $out/bin/ticktick
+
+    # Otherwise it looks "suspicious"
+    chmod -R g-w $out
+  '';
+
+  postFixup = ''
+    substituteInPlace \
+      $out/share/applications/ticktick.desktop \
+      --replace /opt/ $out/opt/
+  '';
+
+  meta = with lib; {
+    description = "The official TickTick app";
+    homepage = https://ticktick.com/;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ spebern ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44e4475033d5..6c5e52276fb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38447,4 +38447,6 @@ with pkgs;
   alsa-scarlett-gui = callPackage ../applications/audio/alsa-scarlett-gui { };
 
   tuner = callPackage ../applications/audio/tuner { };
+
+  ticktick = callPackage ../applications/misc/ticktick { };
 }
