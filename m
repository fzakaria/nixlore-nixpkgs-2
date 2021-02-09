From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docker: increase inotify user instances
Date: Tue, 09 Feb 2021 06:57:51 +0000
Message-ID: <112472.patch.835749939f86@nixpkgs.nixlore.dev>
In-Reply-To: <112472@nixpkgs.nixlore.dev>
References: <112472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112472/commits/835749939f86f623bbc7d16b27c144e4b42789b8
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per issue #36214, it's really common to run into limits here with the
kernel default of '128'.

One easy way to hit this limit is to run ~130 containers, and then run
software that tails their logs in realtime (such as to aggregate them),
since each call to 'docker logs' uses an inotify user instance.

This increases it to a value recommended in an upstream issue.
---
 nixos/modules/virtualisation/docker.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index b1415bf021dd..21c3c42c807b 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -150,6 +150,8 @@ in
 
   config = mkIf cfg.enable (mkMerge [{
       boot.kernelModules = [ "bridge" "veth" ];
+      # The kernel default of 128 is easily reached with containers.
+      boot.kernel.sysctl."fs.inotify.max_user_instances" = mkDefault 8192;
       environment.systemPackages = [ cfg.package ]
         ++ optional cfg.enableNvidia pkgs.nvidia-docker;
       users.groups.docker.gid = config.ids.gids.docker;
