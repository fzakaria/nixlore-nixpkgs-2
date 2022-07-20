From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] avalonia-ilspy: init at 7.2-rc
Date: Wed, 20 Jul 2022 11:15:59 +0000
Message-ID: <182196.patch.11f5cd7c05eb@nixpkgs.nixlore.dev>
In-Reply-To: <182196@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196/commits/11f5cd7c05eb7f3889e8505d9bad46b46f7b4f15
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ilspy/default.nix | 99 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/applications/misc/ilspy/default.nix

diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
new file mode 100644
index 000000000000..56f950c9ebca
--- /dev/null
+++ b/pkgs/applications/misc/ilspy/default.nix
@@ -0,0 +1,99 @@
+{ lib
+, stdenv
+, pkgs
+
+, fetchzip
+, unzip
+, autoPatchelfHook
+, makeWrapper
+, makeDesktopItem
+
+#, stdenv.cc.cc.lib
+, lttng-ust
+, libkrb5
+, zlib
+, fontconfig
+
+, openssl_1_1
+, xorg
+, libX11
+, libICE
+, libSM
+, icu
+}:
+stdenv.mkDerivation rec {
+  pname = "ILSpy";
+  version = "7.2-rc";
+  description = ".NET assembly browser and decompiler.";
+
+  owner = "icsharpcode";
+  repo = "AvaloniaILSpy";
+
+  src = fetchzip {
+    url = "https://github.com/${owner}/${repo}/releases/download/v${version}/Linux.x64.Release.zip";
+    sha256 = "sha256:1crf0ng4l6x70wjlz3r6qw8l166gd52ys11j7ilb4nyy3mkjxk11";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    lttng-ust
+    libkrb5 
+    zlib
+    fontconfig
+  ];
+
+  libraryPath = lib.makeLibraryPath [
+    openssl_1_1
+    libX11
+    libICE
+    libSM
+    icu
+  ];
+
+  unpackPhase = ''unzip -qq ${src}/ILSpy-linux-x64-Release.zip'';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib $out/share/icons/hicolor/scalable/apps
+    cp -r artifacts/linux-x64/** $out/lib
+    cp -r $desktopItem/share/applications $out/share
+    ln -s $out/lib/Images/ILSpy.png $out/share/icons/hicolor/scalable/apps/${pname}.png
+
+    chmod +x $out/lib/${pname}
+    wrapProgram $out/lib/${pname} --prefix LD_LIBRARY_PATH : ${libraryPath}
+    mv $out/lib/${pname} $out/bin
+  '';
+
+  # dotnet runtime requirements
+  preFixup = ''patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/lib/libcoreclrtraceptprovider.so'';
+  dontStrip = true;
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    desktopName = pname;
+    exec = pname;
+    icon = pname;
+    comment = description;
+    categories = [
+      "Development"
+    ];
+    keywords = [
+      ".net"
+      "il"
+      "assembly"
+    ];
+  };
+
+  meta = with lib; {
+    description = description;
+    homepage = "https://github.com/${owner}/${repo}";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ AngryAnt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7babea48246b..7aea992cd37f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27870,6 +27870,8 @@ with pkgs;
     texinfo = texinfo6_7; # Uses @setcontentsaftertitlepage, removed in 6.8.
   };
 
+  ilspy = callPackage ../applications/misc/ilspy { };
+
   imag = callPackage ../applications/misc/imag {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
