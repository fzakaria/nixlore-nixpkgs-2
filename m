From: "tricktron" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] teams: fix preInstall hook
Date: Thu, 27 Jan 2022 14:00:44 +0000
Message-ID: <157006.patch.7d0ef5053f19@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006/commits/7d0ef5053f19f4d57cb23c10937afec1757c9db0
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 .../networking/instant-messengers/teams/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index 1c3902712fdb..11d34c349811 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -150,7 +150,7 @@ let
     dontBuild = true;
 
     installPhase = ''
-      runHook preInstallPhase
+      runHook preInstall
       mkdir -p $out/{Applications/${appName},bin}
       cp -R . $out/Applications/${appName}
       makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
