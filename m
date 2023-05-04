From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] prismlauncher: enable PIE
Date: Thu, 04 May 2023 15:27:09 +0000
Message-ID: <229918.patch.26dda3c45ebd@nixpkgs.nixlore.dev>
In-Reply-To: <229918@nixpkgs.nixlore.dev>
References: <229918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229918/commits/26dda3c45ebdc910527a1f18bce360034bdbdb96
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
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
 
