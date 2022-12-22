From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] classicube: add .desktop file
Date: Thu, 22 Dec 2022 15:34:19 +0000
Message-ID: <207282.patch.408852c4fa05@nixpkgs.nixlore.dev>
In-Reply-To: <207282@nixpkgs.nixlore.dev>
References: <207282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207282/commits/408852c4fa0558296dcbda7cf88c10d626e081b3
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/classicube/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index 05a5fa11931a..a616a37ced0a 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
   postBuild = "cd -";
 
   installPhase = ''
+    runHook preInstall
     mkdir -p "$out/bin"
     cp 'src/ClassiCube' "$out/bin"
     # ClassiCube puts downloaded resources
@@ -75,6 +76,21 @@ stdenv.mkDerivation rec {
     wrapProgram "$out/bin/ClassiCube" \
       --run 'mkdir -p "$HOME/.local/share/ClassiCube"' \
       --run 'cd       "$HOME/.local/share/ClassiCube"'
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/share/applications" "$out/share/resources"
+    cp 'misc/CCicon.png' "$out/share/resources"
+    cat >"$out/share/applications/ClassiCube.desktop" <<EOF
+    [Desktop Entry]
+    Type = Application
+    Exec = "$out/bin/ClassiCube"
+    Icon = "$out/share/resources/CCicon.png"
+    Name = ClassiCube
+    GenericName = Sandbox Block Game
+    Categories = ["Game"]
+    EOF
   '';
 
   meta = with lib; {
