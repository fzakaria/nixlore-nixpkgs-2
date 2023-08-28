From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] olive-editor: remove obsolete substituteInPlace
Date: Mon, 28 Aug 2023 00:56:16 +0000
Message-ID: <251871.patch.0289185cc83d@nixpkgs.nixlore.dev>
In-Reply-To: <251871@nixpkgs.nixlore.dev>
References: <251871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251871/commits/0289185cc83d5348e37c5c9dbba9fb7b84fd939b
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QStringRef is no longer incorrectly used in these places upstream
---
 pkgs/applications/video/olive-editor/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
index 419876236f783..e90781c3d976f 100644
--- a/pkgs/applications/video/olive-editor/default.nix
+++ b/pkgs/applications/video/olive-editor/default.nix
@@ -37,10 +37,6 @@ stdenv.mkDerivation {
   # https://github.com/olive-editor/olive/issues/2200
   patchPhase = ''
     runHook prePatch
-    substituteInPlace ./app/node/project/serializer/serializer.h \
-      --replace 'QStringRef' 'QStringView'
-    substituteInPlace ./app/node/project/serializer/serializer.cpp \
-      --replace 'QStringRef' 'QStringView'
     substituteInPlace ./app/node/project/serializer/serializer230220.cpp \
       --replace 'QStringRef' 'QStringView'
     runHook postPatch
