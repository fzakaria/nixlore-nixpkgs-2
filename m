From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gtk4.updateScript: correct policy
Date: Tue, 23 Nov 2021 15:14:55 +0000
Message-ID: <147133.patch.4304d1e8524d@nixpkgs.nixlore.dev>
In-Reply-To: <147133@nixpkgs.nixlore.dev>
References: <147133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147133/commits/4304d1e8524d8752028e14582c3d127a5f3f1e64
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.5.0 is unstable

(cherry picked from commit ad4ff3050df5292d8ab39e159dbe0f999a641d5a)
---
 pkgs/development/libraries/gtk/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 5a61b78d85a8..d763c99882e0 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -216,6 +216,7 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gtk";
+      versionPolicy = "odd-unstable";
       attrPath = "gtk4";
     };
   };
