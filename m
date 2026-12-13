From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] shuffledns: run version check
Date: Sun, 13 Dec 2026 18:41:09 +0000
Message-ID: <601965.patch.dc1fce5f8c1b@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/dc1fce5f8c1ba653577cc31fc2cebb50f5ef262f
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia26e20776386d077d77b6e712b0961ab6a6a6964
---
 pkgs/by-name/sh/shuffledns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shuffledns/package.nix b/pkgs/by-name/sh/shuffledns/package.nix
index 3c6eca9d9541..53ba54f536b7 100644
--- a/pkgs/by-name/sh/shuffledns/package.nix
+++ b/pkgs/by-name/sh/shuffledns/package.nix
@@ -20,15 +20,15 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/shuffledns" ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  versionCheckProgramArg = "-version";
-
   meta = {
     description = "massDNS wrapper to bruteforce and resolve the subdomains with wildcard handling support";
     longDescription = ''
