From: =?utf-8?q?Marillindi=C3=AB?= <39322938+marillindie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray: allow binding lower ports
Date: Tue, 06 Jun 2023 03:38:06 +0000
Message-ID: <236196.patch.fad8b6d17cc9@nixpkgs.nixlore.dev>
In-Reply-To: <236196@nixpkgs.nixlore.dev>
References: <236196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236196/commits/fad8b6d17cc99748db1e8dd8e8ac2e24fafbd4fb
X-GitHub-Login: marillindie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set CapabilityBoundingSet, AmbientCapabilities and NoNewPrivileges as described in XTLS/xray-install.
---
 nixos/modules/services/networking/xray.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index e2fd83c4dfd9..83655a2f88ef 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -90,6 +90,9 @@ with lib;
       serviceConfig = {
         DynamicUser = true;
         ExecStart = "${cfg.package}/bin/xray -config ${settingsFile}";
+        CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
+        AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
+        NoNewPrivileges = true;
       };
     };
   };
