From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] legendary-gl: Add updateScript
Date: Fri, 09 Dec 2022 18:21:22 +0000
Message-ID: <205347.patch.cd74ac90f511@nixpkgs.nixlore.dev>
In-Reply-To: <205347@nixpkgs.nixlore.dev>
References: <205347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205347/commits/cd74ac90f511496fbdfacbb5eb8bb2039aa8a9d4
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/legendary-gl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
index 54532b2b963d..7def07dfc07f 100644
--- a/pkgs/games/legendary-gl/default.nix
+++ b/pkgs/games/legendary-gl/default.nix
@@ -1,4 +1,5 @@
 { lib
+, gitUpdater
 , fetchFromGitHub
 , buildPythonApplication
 , pythonOlder
@@ -31,4 +32,6 @@ buildPythonApplication rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ equirosa ];
   };
+  
+  passthru.updateScript = gitUpdater { };
 }
