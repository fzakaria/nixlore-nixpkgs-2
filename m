From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sierra-gtk-theme: run hooks in installPhase
Date: Tue, 11 Jan 2022 14:49:27 +0000
Message-ID: <154574.patch.a6f06687d469@nixpkgs.nixlore.dev>
In-Reply-To: <154574@nixpkgs.nixlore.dev>
References: <154574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154574/commits/a6f06687d4697ae3714da21142895c287c7718f7
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/sierra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/themes/sierra/default.nix b/pkgs/data/themes/sierra/default.nix
index 96c756e395b0..93983f87f377 100644
--- a/pkgs/data/themes/sierra/default.nix
+++ b/pkgs/data/themes/sierra/default.nix
@@ -32,9 +32,11 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
     patchShebangs .
     mkdir -p $out/share/themes
     name= ./install.sh --dest $out/share/themes
+    runHook postInstall
   '';
 
   meta = with lib; {
