From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: relax hardening for localthings custom component
Date: Sun, 13 Dec 2026 17:34:01 +0000
Message-ID: <601940.patch.ba551c87681d@nixpkgs.nixlore.dev>
In-Reply-To: <601940@nixpkgs.nixlore.dev>
References: <601940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601940/commits/ba551c87681d16d53f4830c67284aa5758a0a0ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 1d82afab3e090e80e6d348550e8172355694b2f7)
---
 nixos/modules/services/home-automation/home-assistant.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 96328fc7ddf7..93f0cce69f60 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -287,6 +287,10 @@ let
     # Components that require access to cec devices (/dev/cec*)
     "hdmi_cec"
   ];
+  componentsWritingExecutableMemory = [
+    # Custom components, maintained manually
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
+          MemoryDenyWriteExecute = !(any useComponent componentsWritingExecutableMemory);
           NoNewPrivileges = true;
           PrivateTmp = true;
           PrivateUsers = false; # prevents gaining capabilities in the host namespace
