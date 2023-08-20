From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] timetagger: Do not wrap with env variable
Date: Sun, 20 Aug 2023 13:39:16 +0000
Message-ID: <250356.patch.51677234de6d@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/51677234de6d96e50d74c092fb46092c48580ea8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/timetagger/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/timetagger/default.nix b/pkgs/servers/timetagger/default.nix
index 8505a897a675..97345f218363 100644
--- a/pkgs/servers/timetagger/default.nix
+++ b/pkgs/servers/timetagger/default.nix
@@ -24,8 +24,6 @@ python3.pkgs.buildPythonApplication {
     echo "#!${python3.interpreter}" >> $out/bin/timetagger
     cat timetagger/__main__.py >> $out/bin/timetagger
     chmod +x $out/bin/timetagger
-    wrapProgram $out/bin/timetagger \
-      --set TIMETAGGER_BIND "${addr}:${toString port}"
   '';
 }
 
