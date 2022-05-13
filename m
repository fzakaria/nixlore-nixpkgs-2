From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fspy: fix the build
Date: Fri, 13 May 2022 08:25:05 +0000
Message-ID: <172821.patch.710266396ab9@nixpkgs.nixlore.dev>
In-Reply-To: <172821@nixpkgs.nixlore.dev>
References: <172821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172821/commits/710266396ab95ed4dfb66df4cebe8d6603cc5999
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue seems to have been introduced by 6ea33082ac1092db1e870c0fbf8be7108161ad29.

ZHF: #172160
---
 pkgs/applications/misc/fspy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/fspy/default.nix b/pkgs/applications/misc/fspy/default.nix
index f3a5094831e8..d2384446ed3c 100644
--- a/pkgs/applications/misc/fspy/default.nix
+++ b/pkgs/applications/misc/fspy/default.nix
@@ -12,7 +12,7 @@ in appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-    mv $out/bin/${pname}-v${version} $out/bin/${pname}
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
   '';
 
   meta = with lib; {
