From: =?utf-8?q?Johan_Sandstr=C3=B6m?= <loxley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hypnotix: init at 2.0
Date: Wed, 27 Oct 2021 23:15:46 +0000
Message-ID: <143241.patch.79c450b35320@nixpkgs.nixlore.dev>
In-Reply-To: <143241@nixpkgs.nixlore.dev>
References: <143241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143241/commits/79c450b35320ecc32ec09504237a573701b162cc
X-GitHub-Login: loxley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/hypnotix/default.nix | 88 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/applications/video/hypnotix/default.nix

diff --git a/pkgs/applications/video/hypnotix/default.nix b/pkgs/applications/video/hypnotix/default.nix
new file mode 100644
index 000000000000..dab247cd01c8
--- /dev/null
+++ b/pkgs/applications/video/hypnotix/default.nix
@@ -0,0 +1,88 @@
+{ stdenv, lib, fetchFromGitHub, dconf, gettext, glib
+, gsettings-desktop-schemas, gtk3, hicolor-icon-theme
+, mpv, python3, python3Packages, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hypnotix";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "hypnotix";
+    rev = version;
+    sha256 = "1silrdyi1i6dghcxs91vhqw76srmxjqbrqcyzsjmddsv8a0nzaim";
+  };
+
+  buildInputs = [
+    dconf
+    gettext
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    hicolor-icon-theme
+    mpv
+    python3
+    python3Packages.wrapPython
+    wrapGAppsHook
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    imdbpy
+    mpv
+    pycairo
+    pygobject3
+    requests
+    setproctitle
+    unidecode
+    xapp
+  ];
+
+  dontConfigure = true;
+
+  pythonPath = propagatedBuildInputs;
+
+  libPath = lib.makeLibraryPath buildInputs;
+
+  postPatch = ''
+    substituteInPlace usr/bin/hypnotix --replace "/usr/lib/hypnotix" "$out/lib/hypnotix"
+    substituteInPlace usr/lib/hypnotix/hypnotix.py --replace "/usr/share/hypnotix" "$out/share/hypnotix"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D     -t "$out"/bin usr/bin/hypnotix
+    install -D     -t "$out"/lib/hypnotix usr/lib/hypnotix/{common,hypnotix}.py
+    install -Dm644 -t "$out"/lib/hypnotix usr/lib/hypnotix/mpv.py
+    install -Dm644 -t "$out"/share/applications usr/share/applications/hypnotix.desktop
+    install -Dm644 -t "$out"/share/glib-2.0/schemas usr/share/glib-2.0/schemas/org.x.hypnotix.gschema.xml
+    install -Dm644 -t "$out"/share/hypnotix usr/share/hypnotix/*.{css,png,ui}
+    install -Dm644 -t "$out"/share/hypnotix/pictures usr/share/hypnotix/pictures/*.svg
+    install -Dm644 -t "$out"/share/hypnotix/pictures/badges usr/share/hypnotix/pictures/badges/*
+    install -Dm644 -t "$out"/share/icons/hicolor/scalable/apps usr/share/icons/hicolor/scalable/apps/hypnotix.svg
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    ${glib.dev}/bin/glib-compile-schemas "$out"/share/glib-2.0/schemas
+  '';
+
+  preFixup = ''
+    buildPythonPath "$out $pythonPath"
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/:$out/share"
+      --prefix LD_LIBRARY_PATH : ${libPath}
+    )
+  '';
+
+  meta = with lib; {
+    description = "Hypnotix is an IPTV streaming application with support for live TV, movies and series.";
+    homepage = "https://github.com/linuxmint/hypnotix";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.loxley ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2f7eae9c905..3bdf49ebf8a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25667,6 +25667,8 @@ with pkgs;
 
   hyperledger-fabric = callPackage ../tools/misc/hyperledger-fabric { };
 
+  hypnotix = callPackage ../applications/video/hypnotix {};
+
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
     ocamlPackages = ocaml-ng.ocamlPackages_4_08;
   };
