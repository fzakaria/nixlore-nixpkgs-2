From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/openconnect: add hardening flags
Date: Sat, 26 Mar 2022 22:06:13 +0000
Message-ID: <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
In-Reply-To: <165883@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883/commits/e4c93fb04c24119c40676de01ab08c9346e08a8f
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openconnect.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
index 7b2ef48e1c42..de4b505130eb 100644
--- a/nixos/modules/services/networking/openconnect.nix
+++ b/nixos/modules/services/networking/openconnect.nix
@@ -103,6 +103,8 @@ let
           generateConfig name icfg
         } ${icfg.gateway}";
       StandardInput = "file:${icfg.passwordFile}";
+
+      ProtectHome = true;
     };
   };
 in {
