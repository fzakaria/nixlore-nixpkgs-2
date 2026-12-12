From: "Travis" <112346662+travbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bookorbit: drop nonexistent @chmod syscall group
Date: Sat, 12 Dec 2026 21:52:57 +0000
Message-ID: <601546.patch.b0d920a26f61@nixpkgs.nixlore.dev>
In-Reply-To: <601546@nixpkgs.nixlore.dev>
References: <601546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601546/commits/b0d920a26f6159cf07a2ec06648f0d7969784f7c
X-GitHub-Login: travbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chmod is not a systemd syscall group, so systemd ignored it and logged  "Unknown system call group, ignoring: @chmod" on every reload. chmod is already allowed through @system-service, so the filter is unchanged.
---
 nixos/modules/services/web-apps/bookorbit.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
index 97a6a9eb73d5..7b6a671fe18d 100644
--- a/nixos/modules/services/web-apps/bookorbit.nix
+++ b/nixos/modules/services/web-apps/bookorbit.nix
@@ -161,7 +161,6 @@ in
             "~@privileged"
             "~@resources"
             "@chown"
-            "@chmod"
           ];
 
           RestrictAddressFamilies = [
