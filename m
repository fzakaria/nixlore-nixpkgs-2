From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] st: run preInstall and postInstall hooks
Date: Wed, 19 May 2021 20:16:19 +0000
Message-ID: <123722.patch.b9768ebfd05d@nixpkgs.nixlore.dev>
In-Reply-To: <123722@nixpkgs.nixlore.dev>
References: <123722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123722/commits/b9768ebfd05dfd7d879d3ffbbbb511a62d43e3e3
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/st/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/st/default.nix b/pkgs/applications/terminal-emulators/st/default.nix
index b240387584f2..591b68b49ab0 100644
--- a/pkgs/applications/terminal-emulators/st/default.nix
+++ b/pkgs/applications/terminal-emulators/st/default.nix
@@ -51,7 +51,9 @@ stdenv.mkDerivation rec {
   ] ++ extraLibs;
 
   installPhase = ''
+    runHook preInstall
     TERMINFO=$out/share/terminfo make install PREFIX=$out
+    runHook postInstall
   '';
 
   meta = {
