From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orca-c: explicitly call `preInstall` & `postInstall` hooks during `installPhase`
Date: Thu, 20 May 2021 16:24:08 +0000
Message-ID: <123810.patch.cea842ddfa44@nixpkgs.nixlore.dev>
In-Reply-To: <123810@nixpkgs.nixlore.dev>
References: <123810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123810/commits/cea842ddfa44da6ecdce37b64d7a9399ef9ae4e0
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/orca-c/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/orca-c/default.nix b/pkgs/applications/audio/orca-c/default.nix
index 088e7f97e4ed..2c3a8fb1390f 100644
--- a/pkgs/applications/audio/orca-c/default.nix
+++ b/pkgs/applications/audio/orca-c/default.nix
@@ -17,8 +17,12 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     install build/orca $out/bin/orca
+
+    runHook postInstall
   '';
 
   meta = with lib; {
