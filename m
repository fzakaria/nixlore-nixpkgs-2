From: "creator54" <hi.creator54@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ani-cli: 2.2 -> 3.2
Date: Sun, 03 Jul 2022 18:51:39 +0000
Message-ID: <180037.patch.399625790ec7@nixpkgs.nixlore.dev>
In-Reply-To: <180037@nixpkgs.nixlore.dev>
References: <180037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180037/commits/399625790ec7cee2a343786a8cd1d0573f7b908e
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 85f2e4b8ad89..d2c92b50122b 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -4,6 +4,8 @@
 , lib
 , gnugrep
 , gnused
+, gawk
+, ffmpeg
 , curl
 , openssl
 , mpv
@@ -12,13 +14,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "ani-cli";
-  version = "2.2";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ani-cli";
     rev = "v${version}";
-    sha256 = "sha256-B/bIGrSQmKZFh3PpsbwivR2QKLMHIypWLxWuufiFHw4=";
+    sha256 = "LSyqcJX+bPW/qtO3FaZh9RaXW2xeGc/9tdC2CmhDwUw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -26,12 +28,15 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 ani-cli $out/bin/ani-cli
+    install -Dm755 ./bin/ani-cli $out/bin/ani-cli
+
+    mv ./lib $out/
 
     wrapProgram $out/bin/ani-cli \
-      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 ]}
+      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 gawk ffmpeg ]}
 
     runHook postInstall
+
   '';
 
   meta = with lib; {
