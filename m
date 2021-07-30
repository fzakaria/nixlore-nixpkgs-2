From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] Added ExecStop to nordvpnd to ensure disconnection before shutdown
Date: Fri, 30 Jul 2021 15:26:03 +0000
Message-ID: <132082.patch.5c87dcdc0be1@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/5c87dcdc0be11fd8086e2a93be3553bfd18dbeee
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index d2fae9fddc25..0b85d6d36f71 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -77,6 +77,7 @@ in {
 
       serviceConfig = {
         ExecStart = "${package}/bin/nordvpnd";
+        ExecStop = "${package}/bin/nordvpn disconnect";
         StateDirectory = "nordvpn";
       };
     };
