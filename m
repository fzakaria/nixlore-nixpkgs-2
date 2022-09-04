From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/vaultwarden: Restart=always
Date: Sun, 04 Sep 2022 17:05:03 +0000
Message-ID: <189744.patch.7d009061c96d@nixpkgs.nixlore.dev>
In-Reply-To: <189744@nixpkgs.nixlore.dev>
References: <189744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189744/commits/7d009061c96d51b56c475016b9d9183902dc0699
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no reason vaultwarden should remain not started
---
 nixos/modules/services/security/vaultwarden/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 9351bff448d3..f33ed300baf5 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -197,6 +197,7 @@ ADMIN_TOKEN=...copy-paste a unique generated secret token here...
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         StateDirectory = "bitwarden_rs";
         StateDirectoryMode = "0700";
+        Restart = "always";
       };
       wantedBy = [ "multi-user.target" ];
     };
