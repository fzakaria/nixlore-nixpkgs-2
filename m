From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] prismlauncher: enable PIE
Date: Fri, 26 May 2023 00:48:28 +0000
Message-ID: <234104.patch.4db04e90a317@nixpkgs.nixlore.dev>
In-Reply-To: <234104@nixpkgs.nixlore.dev>
References: <234104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234104/commits/4db04e90a317d9d5e4ca28412c569a388c021828
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 26dda3c45ebdc910527a1f18bce360034bdbdb96)
---
 pkgs/games/prismlauncher/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
index 2e7defef059d..eb83de0d0b65 100644
--- a/pkgs/games/prismlauncher/default.nix
+++ b/pkgs/games/prismlauncher/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
     tomlplusplus
   ] ++ lib.optional gamemodeSupport gamemode;
 
+  hardeningEnable = [ "pie" ];
+
   cmakeFlags = lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
     ++ lib.optionals (lib.versionAtLeast qtbase.version "6") [ "-DLauncher_QT_VERSION_MAJOR=6" ];
 
