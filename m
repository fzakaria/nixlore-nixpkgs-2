From: "tricktron" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] teams: fix postInstall hook
Date: Thu, 27 Jan 2022 14:00:45 +0000
Message-ID: <157006.patch.a703e91df1d7@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006/commits/a703e91df1d701c4f8fd7b4e40dc741b774b5bec
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 .../networking/instant-messengers/teams/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index 11d34c349811..84310498eee4 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -154,7 +154,7 @@ let
       mkdir -p $out/{Applications/${appName},bin}
       cp -R . $out/Applications/${appName}
       makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
-      runHook postInstallPhase
+      runHook postInstall
     '';
   };
 in
