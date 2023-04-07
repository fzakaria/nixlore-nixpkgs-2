From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dt-shell-color-scripts: remove
Date: Fri, 07 Apr 2023 02:08:35 +0000
Message-ID: <225087.patch.3ac2ba8e8870@nixpkgs.nixlore.dev>
In-Reply-To: <225087@nixpkgs.nixlore.dev>
References: <225087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225087/commits/3ac2ba8e8870ad03a149f97d94d9d8fd9528ed77
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/dt-shell-color-scripts/default.nix   | 45 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 46 deletions(-)
 delete mode 100644 pkgs/tools/misc/dt-shell-color-scripts/default.nix

diff --git a/pkgs/tools/misc/dt-shell-color-scripts/default.nix b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
deleted file mode 100644
index 4dedbd66b332..000000000000
--- a/pkgs/tools/misc/dt-shell-color-scripts/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, installShellFiles
-, runtimeShell
-, makeWrapper
-}:
-
-stdenv.mkDerivation {
-  pname = "dt-shell-color-scripts";
-  version = "unstable-2022-07-25";
-
-  src = fetchFromGitLab {
-    owner = "dwt1";
-    repo = "shell-color-scripts";
-    rev = "da2e3c512b94f312ee54a38d5cde131b0511ad01";
-    sha256 = "sha256-cdTgBbtsbJHaJuLIcZh0g0jKOrQyFx3P6QhYNx8hz0U=";
-  };
-
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
-
-  installPhase = ''
-    runHook preInstall
-    patchShebangs ./colorscript.sh
-    patchShebangs ./colorscripts
-    mkdir -p $out/bin
-    mkdir -p $out/opt/shell-color-scripts/
-    cp -r colorscripts $out/opt/shell-color-scripts/colorscripts
-    installManPage colorscript.1
-    installShellCompletion --fish completions/colorscript.fish
-    installShellCompletion --zsh completions/_colorscript
-    chmod +x colorscript.sh
-    cp colorscript.sh $out/bin/colorscript
-    substituteInPlace $out/bin/colorscript \
-      --replace "/opt/shell-color-scripts/colorscripts" "$out/opt/shell-color-scripts/colorscripts"
-    runHook postInstall
-  '';
-
-    meta = with lib; {
-      description = "A collection of shell color scripts collected by dt (Derek Taylor)";
-      homepage = "https://gitlab.com/dwt1/shell-color-scripts";
-      license = with licenses; [ mit ];
-      maintainers = with maintainers; [ drzoidberg ];
-    };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c5ffc004877..d98acd81d359 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4564,7 +4564,6 @@ with pkgs;
 
   dtools = callPackage ../development/tools/dtools { };
 
-  dt-shell-color-scripts = callPackage ../tools/misc/dt-shell-color-scripts { };
 
   dtrx = callPackage ../tools/compression/dtrx { };
 
