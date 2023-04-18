From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: fix application icon path
Date: Tue, 18 Apr 2023 18:48:01 +0000
Message-ID: <226903.patch.13a57060921a@nixpkgs.nixlore.dev>
In-Reply-To: <226903@nixpkgs.nixlore.dev>
References: <226903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226903/commits/13a57060921a61854b4ece2dc3ac5d16776cb5bb
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teams/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index f572a4c3f002..1f21891c799e 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -102,6 +102,10 @@ let
       mv share/teams $out/opt/
       mv share $out/share
 
+      mkdir -p $out/share/icons/hicolor/512x512/apps
+      mv $out/share/pixmaps/teams.png $out/share/icons/hicolor/512x512/apps
+      rmdir $out/share/pixmaps
+
       substituteInPlace $out/share/applications/teams.desktop \
         --replace /usr/bin/ ""
 
