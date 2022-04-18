From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: socket-activate ssh-agent
Date: Mon, 18 Apr 2022 03:09:55 +0000
Message-ID: <169155.patch.b007f235eec7@nixpkgs.nixlore.dev>
In-Reply-To: <169155@nixpkgs.nixlore.dev>
References: <169155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169155/commits/b007f235eec7042fa984a70e8369bfe1b0998074
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a systemd user socket for ssh-agent listening on
$XDG_RUNTIME_DIR/ssh-agent and run the agent in the foreground
(`ssh-agent -D`, Type=simple) without `-a`, so it uses the listening
socket systemd passes in via LISTEN_FDS instead of creating its own.
The ExecStartPre that unlinked a stale socket is no longer needed.
---
 nixos/modules/programs/ssh.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 8fa7fc473066..37d73c5e6500 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -478,20 +478,18 @@ in
 
     environment.etc."ssh/ssh_known_hosts".text = knownHostsText;
 
-    # FIXME: this should really be socket-activated for über-awesomeness.
     systemd.user.services.ssh-agent = lib.mkIf cfg.startAgent {
       description = "SSH Agent";
-      wantedBy = [ "default.target" ];
+      requires = [ "ssh-agent.socket" ];
+      after = [ "ssh-agent.socket" ];
       unitConfig.ConditionUser = "!@system";
       serviceConfig = {
-        ExecStartPre = "${pkgs.coreutils}/bin/rm -f %t/ssh-agent";
         ExecStart =
-          "${cfg.package}/bin/ssh-agent "
+          "${cfg.package}/bin/ssh-agent -D "
           + lib.optionalString (cfg.agentTimeout != null) "-t ${cfg.agentTimeout} "
-          + lib.optionalString (cfg.agentPKCS11Whitelist != null) "-P ${cfg.agentPKCS11Whitelist} "
-          + "-a %t/ssh-agent";
+          + lib.optionalString (cfg.agentPKCS11Whitelist != null) "-P ${cfg.agentPKCS11Whitelist}";
         StandardOutput = "null";
-        Type = "forking";
+        Type = "simple";
         Restart = "on-failure";
         SuccessExitStatus = "0 2";
       };
@@ -502,6 +500,19 @@ in
       environment.DISPLAY = "fake"; # required to make ssh-agent start $SSH_ASKPASS
     };
 
+    systemd.user.sockets.ssh-agent = lib.mkIf cfg.startAgent {
+      description = "SSH Agent socket";
+      wantedBy = [ "sockets.target" ];
+      unitConfig.ConditionUser = "!@system";
+      socketConfig = {
+        ListenStream = "%t/ssh-agent";
+        SocketMode = "0600";
+        DirectoryMode = "0700";
+        Priority = 6;
+        Backlog = 5;
+      };
+    };
+
     environment.extraInit = lib.optionalString cfg.startAgent ''
       if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
         export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
