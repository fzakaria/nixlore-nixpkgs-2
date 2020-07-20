From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: hash known_hosts file
Date: Mon, 20 Jul 2020 16:29:03 +0000
Message-ID: <93542.patch.4101780e8c72@nixpkgs.nixlore.dev>
In-Reply-To: <93542@nixpkgs.nixlore.dev>
References: <93542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93542/commits/4101780e8c72a64c6e1654208cd7a492dba3e571
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ssh-keygen(1):

> -H     Hash a known_hosts file.  This replaces all hostnames and
>        addresses with hashed representations within the specified
>        file;  the original content is moved to a file with a .old
>        suffix.  These hashes may be used normally by ssh and sshd,
>        but they do not reveal identifying information should the
>        file's contents be disclosed.  This option will not modify
>        existing hashed hostnames and is therefore safe to use on
>        files that mix hashed and non-hashed names.
---
 nixos/doc/manual/release-notes/rl-2009.xml |  8 ++++++++
 nixos/modules/programs/ssh.nix             | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 97b94c5756a7..116a80b33fd2 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -531,6 +531,14 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
      to be used for every display-manager in NixOS.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     SSH public keys in <literal>programs.ssh.knownHosts</literal> now produce a <literal>ssh_known_hosts</literal>
+     file, that only contains hashed entries.  This provides security as an attacker cannot easily derive
+     the remotes accessible from a compromised machine.  At the same time the contents of that file are now
+     illegible for legitimate use cases.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index a983ffa4b890..96016cce60f0 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -25,6 +25,14 @@ let
       + (if h.publicKey != null then h.publicKey else readFile h.publicKeyFile)
     )) + "\n";
 
+  # We hash all entries in programs.ssh.knownHosts so an attacker cannot easily
+  # derive all possible destinations from an ssh_known_hosts file.
+  knownHostsFile = pkgs.runCommand "hashed-known_hosts" { } ''
+      cp ${builtins.toFile "unhashed-known_hosts" knownHostsText} known_hosts
+      ${pkgs.buildPackages.openssh}/bin/ssh-keygen -H -f known_hosts;
+      cp known_hosts $out
+    '';
+
 in
 {
   ###### interface
@@ -264,7 +272,7 @@ in
         ${optionalString (cfg.macs != null) "MACs ${concatStringsSep "," cfg.macs}"}
       '';
 
-    environment.etc."ssh/ssh_known_hosts".text = knownHostsText;
+    environment.etc."ssh/ssh_known_hosts".source = knownHostsFile;
 
     # FIXME: this should really be socket-activated for über-awesomeness.
     systemd.user.services.ssh-agent = mkIf cfg.startAgent
