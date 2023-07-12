From: =?utf-8?q?0/=E2=88=9E?= <thomas.omans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update pkgs.pomodoro
Date: Wed, 12 Jul 2023 14:53:43 +0000
Message-ID: <243085.patch.67bfac774429@nixpkgs.nixlore.dev>
In-Reply-To: <243085@nixpkgs.nixlore.dev>
References: <243085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243085/commits/67bfac7744292e95733f329cb589ca4c46b624c3
X-GitHub-Login: darkone23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not broken on darwin...

(works on my m1)
---
 pkgs/applications/misc/pomodoro/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
index d180c8e436e7..a49799222f00 100644
--- a/pkgs/applications/misc/pomodoro/default.nix
+++ b/pkgs/applications/misc/pomodoro/default.nix
@@ -18,8 +18,6 @@ rustPlatform.buildRustPackage rec {
     description = "A simple CLI pomodoro timer using desktop notifications written in Rust";
     homepage = "https://github.com/SanderJSA/Pomodoro";
     license = licenses.mit;
-    maintainers = with maintainers; [ annaaurora ];
-    # error: redefinition of module 'ObjectiveC'
-    broken = stdenv.isDarwin;
+    maintainers = with maintainers; [ annaaurora darkone23 ];
   };
 }
