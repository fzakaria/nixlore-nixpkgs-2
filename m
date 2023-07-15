From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-external-data-checker: init at 0-unstable-2023-04-27
Date: Sat, 15 Jul 2023 14:11:34 +0000
Message-ID: <243652.patch.397695b1eea9@nixpkgs.nixlore.dev>
In-Reply-To: <243652@nixpkgs.nixlore.dev>
References: <243652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243652/commits/397695b1eea9bb1a58e115cba33f19a607457afb
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flatpak-external-data-checker/default.nix | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/tools/flatpak-external-data-checker/default.nix

diff --git a/pkgs/development/tools/flatpak-external-data-checker/default.nix b/pkgs/development/tools/flatpak-external-data-checker/default.nix
new file mode 100644
index 000000000000..79e9941e921f
--- /dev/null
+++ b/pkgs/development/tools/flatpak-external-data-checker/default.nix
@@ -0,0 +1,77 @@
+{ lib
+, fetchFromGitHub
+, python3
+, unstableGitUpdater
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "flatpak-external-data-checker";
+  version = "0-unstable-2023-04-27";
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "flathub";
+    repo = "flatpak-external-data-checker";
+    rev = "4766d06d7af38d0b749c1975a9938ec6dd9ea138";
+    hash = "sha256-mMnjbUf9/A6HCBbNT0+n7unt+kq3Rb2vIWmJ6JG6j+E=";
+  };
+
+  buildInputs = [
+    python3
+  ];
+
+  pythonPath = with python3.pkgs; [
+    pygobject3
+    requests
+    pygithub
+    ruamel-yaml
+    toml
+    pyelftools
+    aiohttp
+    semver
+    jsonschema
+    editorconfig
+    lxml
+    packaging
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    datadir="$out/share/flatpak-external-data-checker"
+    mkdir -p "$out/bin" "$datadir"
+
+    cp -r \
+      canonicalize-manifest \
+      flatpak-external-data-checker \
+      src/ \
+      "$datadir"
+
+    ln -s "$datadir/canonicalize-manifest" "$datadir/flatpak-external-data-checker" "$out/bin"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # Prevent Python modules from being accidentally wrapped.
+    find "$datadir/src" -type f -executable -exec chmod -x '{}' ';'
+
+    # Wrap the entry points.
+    wrapPythonProgramsIn "$datadir" "$out $pythonPath"
+  '';
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = with lib; {
+    description = "Tool for checking if the external data used in Flatpak manifests is still up to date";
+    homepage = "https://github.com/flathub/flatpak-external-data-checker";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c585a3a0eeb4..31ef4230c063 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7746,6 +7746,8 @@ with pkgs;
     binutils = binutils-unwrapped;
   };
 
+  flatpak-external-data-checker = callPackage ../development/tools/flatpak-external-data-checker { };
+
   fltrdr = callPackage ../tools/misc/fltrdr {
     icu = icu63;
   };
