From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/misc/pomodoro/default.nix
Date: Wed, 20 Jul 2022 14:52:06 +0000
Message-ID: <182212.patch.37b39a41a58b@nixpkgs.nixlore.dev>
In-Reply-To: <182212@nixpkgs.nixlore.dev>
References: <182212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182212/commits/37b39a41a58b7c9f59e123c5c70557df996b79ce
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pomodoro/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
index 2f2e05167338..d180c8e436e7 100644
--- a/pkgs/applications/misc/pomodoro/default.nix
+++ b/pkgs/applications/misc/pomodoro/default.nix
@@ -19,5 +19,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/SanderJSA/Pomodoro";
     license = licenses.mit;
     maintainers = with maintainers; [ annaaurora ];
+    # error: redefinition of module 'ObjectiveC'
+    broken = stdenv.isDarwin;
   };
 }
