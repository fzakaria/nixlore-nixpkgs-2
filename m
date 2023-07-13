From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] famistudio-bin: Drop
Date: Thu, 13 Jul 2023 10:11:59 +0000
Message-ID: <243238.patch.ee6c911964c6@nixpkgs.nixlore.dev>
In-Reply-To: <243238@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238/commits/ee6c911964c614b0b09468c64e1c27be0cfc27ca
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently not of use anymore, separate commit for easier revertability.
---
 pkgs/by-name/fa/famistudio-bin/package.nix | 70 ----------------------
 1 file changed, 70 deletions(-)
 delete mode 100644 pkgs/by-name/fa/famistudio-bin/package.nix

diff --git a/pkgs/by-name/fa/famistudio-bin/package.nix b/pkgs/by-name/fa/famistudio-bin/package.nix
deleted file mode 100644
index 553cff75cb20..000000000000
--- a/pkgs/by-name/fa/famistudio-bin/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib
-, stdenv
-, fetchzip
-, autoPatchelfHook
-, dotnet-runtime
-, ffmpeg
-, libglvnd
-, makeWrapper
-, openal
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "famistudio-bin";
-  version = "4.1.3";
-
-  src = fetchzip {
-    url = "https://github.com/BleuBleu/FamiStudio/releases/download/${finalAttrs.version}/FamiStudio${lib.replaceStrings ["."] [""] finalAttrs.version}-LinuxAMD64.zip";
-    stripRoot = false;
-    hash = "sha256-eAdv0oObczbs8QLGYbxCrdFk/gN5DOCJ1dp/tg8JWIc=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    dotnet-runtime
-    ffmpeg
-    libglvnd
-    openal
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,lib/famistudio}
-    mv * $out/lib/famistudio
-
-    makeWrapper ${lib.getExe dotnet-runtime} $out/bin/FamiStudio \
-      --add-flags $out/lib/famistudio/FamiStudio.dll \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]} \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
-
-    # Bundled openal lib freezes the application
-    rm $out/lib/famistudio/libopenal32.so
-    ln -s ${openal}/lib/libopenal.so $out/lib/famistudio/libopenal32.so
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://famistudio.org/";
-    description = "NES Music Editor (binary distribution)";
-    longDescription = ''
-      FamiStudio is very simple music editor for the Nintendo Entertainment System
-      or Famicom. It is targeted at both chiptune artists and NES homebrewers.
-    '';
-    license = licenses.mit;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "FamiStudio";
-  };
-})
