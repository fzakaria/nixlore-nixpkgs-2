From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: add bunx cli
Date: Thu, 03 Aug 2023 07:58:45 +0000
Message-ID: <246930.patch.c0754f9035d4@nixpkgs.nixlore.dev>
In-Reply-To: <246930@nixpkgs.nixlore.dev>
References: <246930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246930/commits/c0754f9035d4d95d186a3a77a2be59eaf1320d5f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a symlink to bun, which detects it's being run as bunx by
checking argv.
---
 pkgs/development/web/bun/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index 6eacf78e56ab..74d98174bc26 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -25,7 +25,10 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+
     install -Dm 755 ./bun $out/bin/bun
+    ln -s $out/bin/bun $out/bin/bunx
+
     runHook postInstall
   '';
   passthru = {
