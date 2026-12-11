From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/home-assistant: allow WX memory for localthings
Date: Fri, 11 Dec 2026 19:52:22 +0000
Message-ID: <600983.patch.34405032a3a1@nixpkgs.nixlore.dev>
In-Reply-To: <600983@nixpkgs.nixlore.dev>
References: <600983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600983/commits/34405032a3a180cdfa0b438db2d8bd2b7c7a2e74
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ew. ew. oof. ew. oof.
---
 nixos/modules/services/home-automation/home-assistant.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 96328fc7ddf7..03dfc5611c18 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -287,6 +287,10 @@ let
     # Components that require access to cec devices (/dev/cec*)
     "hdmi_cec"
   ];
+  componentsUsingWXMemory = [
+    # Components that require W&X memory. Don't ask.
+    "localthings"
+  ];
 in
 {
   imports = [
@@ -1043,7 +1047,7 @@ in
             ];
           DevicePolicy = "closed";
           LockPersonality = true;
-          MemoryDenyWriteExecute = true;
+          MemoryDenyWriteExecute = !(any useComponent componentsUsingWXMemory);
           NoNewPrivileges = true;
           PrivateTmp = true;
           PrivateUsers = false; # prevents gaining capabilities in the host namespace
