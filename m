From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: create home directory for the pipewire user when running systemwide
Date: Fri, 10 Jun 2022 07:30:55 +0000
Message-ID: <177138.patch.523e6da72955@nixpkgs.nixlore.dev>
In-Reply-To: <177138@nixpkgs.nixlore.dev>
References: <177138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177138/commits/523e6da72955ef843108c2db1b703fb7609556da
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wireplumber wants to store state there

(cherry picked from commit 955d1a6dde9862822fbb0f2d6be9bfa51fdbc689)
---
 nixos/modules/services/desktops/pipewire/pipewire.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 1323336d866e..7aac1c96fecb 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -251,6 +251,8 @@ in {
         ] ++ lib.optional config.security.rtkit.enable "rtkit";
         description = "Pipewire system service user";
         isSystemUser = true;
+        home = "/var/lib/pipewire";
+        createHome = true;
       };
       groups.pipewire.gid = config.ids.gids.pipewire;
     };
