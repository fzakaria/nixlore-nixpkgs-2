From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamja: init at 1.0.0-beta.8
Date: Sun, 16 Jul 2023 14:56:35 +0000
Message-ID: <243815.patch.45578c0f9c3f@nixpkgs.nixlore.dev>
In-Reply-To: <243815@nixpkgs.nixlore.dev>
References: <243815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243815/commits/45578c0f9c3f02e90f17f8d614721d1e6d461295
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initializing with beta version as there is no stable release yet
---
 pkgs/applications/misc/gamja/default.nix | 42 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/misc/gamja/default.nix

diff --git a/pkgs/applications/misc/gamja/default.nix b/pkgs/applications/misc/gamja/default.nix
new file mode 100644
index 000000000000..ecbb51e38299
--- /dev/null
+++ b/pkgs/applications/misc/gamja/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, buildNpmPackage
+, python3
+, writeText
+# optional configuration attrSet, see https://git.sr.ht/~emersion/gamja#configuration-file for possible values
+, gamjaConfig ? null
+}:
+
+buildNpmPackage rec {
+  pname = "gamja";
+  version = "1.0.0-beta.8";
+
+  src = fetchFromSourcehut {
+    owner = "~emersion";
+    repo = "gamja";
+    rev = "v${version}";
+    hash = "sha256-viyNE6R22jN98OUSsNp1kdH8VAiXlIQWitamPJlXMCQ=";
+  };
+
+  npmDepsHash = "sha256-3rpMoYHRkYHriSYyNBW9uufbJuBQR4WrdStib5FtYfw=";
+
+  # without this, the aarch64-linux build fails
+  nativeBuildInputs = [ python3 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+    ${lib.optionalString (gamjaConfig != null) "cp ${writeText "gamja-config" (builtins.toJSON gamjaConfig)} $out/config.json"}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A simple IRC web client";
+    homepage = "https://git.sr.ht/~emersion/gamja";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ apfelkuchen6 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29b17dcd52c7..b93bad344cf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39681,6 +39681,8 @@ with pkgs;
     gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
   };
 
+  gamja = callPackage ../applications/misc/gamja { };
+
   gammu = callPackage ../applications/misc/gammu { };
 
   ghostscript = callPackage ../misc/ghostscript { };
