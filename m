From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] virtualisation.lxc: use openFirewall instead of allowedTCPPorts
Date: Wed, 28 Apr 2021 02:26:25 +0000
Message-ID: <120965.patch.d203189dbfbd@nixpkgs.nixlore.dev>
In-Reply-To: <120965@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965/commits/d203189dbfbd7a6887f1e85adbe2ac7fe579dfef
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxc-container.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index 21824c72a8b9..2b45ddbc16a6 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -115,6 +115,6 @@ in
     services.openssh.startWhenNeeded = mkDefault true;
 
     # Allow ssh connections
-    networking.firewall.allowedTCPPorts = [ 22 ];
+    services.openssh.openFirewall = mkDefault true;
   };
 }
