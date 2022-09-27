From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nats: loosen systemd syscall filter
Date: Tue, 27 Sep 2022 17:15:06 +0000
Message-ID: <193211.patch.1391d5424cdd@nixpkgs.nixlore.dev>
In-Reply-To: <193211@nixpkgs.nixlore.dev>
References: <193211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193211/commits/1391d5424cddcf7f7d5bb4777068e6c57051abad
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nats.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
index dd732d2a9fca..16d7eda0f71c 100644
--- a/nixos/modules/services/networking/nats.nix
+++ b/nixos/modules/services/networking/nats.nix
@@ -121,6 +121,7 @@ in {
           PrivateDevices = true;
           PrivateTmp = true;
           PrivateUsers = true;
+          PrivateIPC = true;
           ProcSubset = "pid";
           ProtectClock = true;
           ProtectControlGroups = true;
@@ -137,7 +138,7 @@ in {
           RestrictNamespaces = true;
           RestrictRealtime = true;
           RestrictSUIDSGID = true;
-          SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
+          SystemCallFilter = [ "@system-service" "~@privileged" ];
           UMask = "0077";
         }
       ];
