From: "Jelle Besseling" <jelle@bigbridge.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: set coredump ulimit to 0
Date: Fri, 23 Jun 2023 01:58:00 +0000
Message-ID: <239276.patch.fc6ae812cb03@nixpkgs.nixlore.dev>
In-Reply-To: <239276@nixpkgs.nixlore.dev>
References: <239276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239276/commits/fc6ae812cb032bda1587c86f33c7b54a3f5a11fb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 53a3ddfab88c4e45be8fe4d69f70fa11672c2c90)
---
 nixos/modules/services/security/vault.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index 7b9e31a8d990..18d981cdb0d2 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -221,6 +221,7 @@ in
         ProtectHome = "read-only";
         AmbientCapabilities = "cap_ipc_lock";
         NoNewPrivileges = true;
+        LimitCORE = 0;
         KillSignal = "SIGINT";
         TimeoutStopSec = "30s";
         Restart = "on-failure";
