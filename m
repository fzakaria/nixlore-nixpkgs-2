From: "Marc Jakobi" <mrcjkb89@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnupg: (fix) use runtimeShell to call updatestartuptty
Date: Tue, 03 Jan 2023 18:06:53 +0000
Message-ID: <208904.patch.19c57db58d08@nixpkgs.nixlore.dev>
In-Reply-To: <208904@nixpkgs.nixlore.dev>
References: <208904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208904/commits/19c57db58d08ba5d0f9cf04774239b765e561a4f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9cc1e97f615b66e3f89fe0d1b7277fce44bd07aa)
---
 nixos/modules/programs/gnupg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index 828f24f99111..cb8d0ecff4cb 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -135,7 +135,7 @@ in
       # The SSH agent protocol doesn't have support for changing TTYs; however we
       # can simulate this with the `exec` feature of openssh (see ssh_config(5))
       # that hooks a command to the shell currently running the ssh program.
-      Match host * exec "${cfg.package}/bin/gpg-connect-agent --quiet updatestartuptty /bye >/dev/null 2>&1"
+      Match host * exec "${pkgs.runtimeShell} -c '${cfg.package}/bin/gpg-connect-agent --quiet updatestartuptty /bye >/dev/null 2>&1'"
     '';
 
     environment.extraInit = mkIf cfg.agent.enableSSHSupport ''
