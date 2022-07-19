From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: Fix application icon path.
Date: Tue, 19 Jul 2022 16:37:43 +0000
Message-ID: <182111.patch.253d5e4bd65a@nixpkgs.nixlore.dev>
In-Reply-To: <182111@nixpkgs.nixlore.dev>
References: <182111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182111/commits/253d5e4bd65a4593729a8c1fb9e5db78254cda1a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teams/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index dd4e104aa66a..79b340888cc5 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -156,6 +156,11 @@ let
       makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
       runHook postInstall
     '';
+
+    postInstall = ''
+      substituteInPlace $out/share/applications/teams.desktop \
+        --replace "Icon=teams" "Icon=$out/share/pixmaps/teams.png"
+    '';
   };
 in
 if stdenv.isDarwin
