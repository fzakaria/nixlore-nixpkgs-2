From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qemu-guest-agent: Add socket
Date: Mon, 22 Feb 2021 17:39:33 +0000
Message-ID: <114017.patch.5194cf71930f@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017/commits/5194cf71930f402ea18b590ee4761a87769b4ba6
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-guest-agent.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index 6a735f451a7e..7265ea13917a 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -35,6 +35,11 @@ in {
           RestartSec = 0;
         };
       };
+      systemd.sockets.qemu-guest-agent = {
+        description = "QEMU Guest Agent socket";
+        wantedBy = [ "sockets.target" ];
+        listenStreams = [ "/run/qga.sock" ];
+      };
     }
   ]
   );
