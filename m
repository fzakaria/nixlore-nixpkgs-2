From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/unbound: drop ReadWritePaths from systemd unit configuration
Date: Tue, 20 Oct 2020 21:56:53 +0000
Message-ID: <101218.patch.aadc07618aff@nixpkgs.nixlore.dev>
In-Reply-To: <101218@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218/commits/aadc07618aff8106f888c67383fb32e471dd817e
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of the configured paths should be implicit due to RuntimeDirectory
& StateDirectory.
---
 nixos/modules/services/networking/unbound.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index bc2d5e550ba1..07e58481a77a 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -176,7 +176,6 @@ in
         RestrictNamespaces = true;
         LockPersonality = true;
         RestrictSUIDSGID = true;
-        ReadWritePaths = [ "/run/unbound" "${stateDir}" ];
       };
     };
     # If networkmanager is enabled, ask it to interface with unbound.
