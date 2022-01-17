From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshd: Assert that users keys are all one-line
Date: Mon, 17 Jan 2022 22:57:04 +0000
Message-ID: <155427.patch.7d379773d279@nixpkgs.nixlore.dev>
In-Reply-To: <155427@nixpkgs.nixlore.dev>
References: <155427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155427/commits/7d379773d2790dc8da5f3385f3bad8c9dc909fc3
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider this function for constructing a value for
'users.users.${u}.openssh.authorizedKeys':

    restricted_ssh_keys = command: keys:
      let
        prefix = ''
          command="${command}",no-pty,no-agent-forwarding,no-port-forwarding,no-X11-forwarding
        '';
      in map (key: "${prefix} ${key}") keys;

The 'prefix' string actually ends with a newline character, which has
been unintentionally added while modifying the SSH options.
This results in a key being:

    ''
      command="...",options...
      MY_KEY
    ''

which is not interpreted as a key entry but two, because of the way the
key file is constructed.
---
 nixos/modules/services/networking/ssh/sshd.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 004b4f99670f..02ed22bfec6e 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -65,10 +65,13 @@ let
   authKeysFiles = let
     mkAuthKeyFile = u: nameValuePair "ssh/authorized_keys.d/${u.name}" {
       mode = "0444";
-      source = pkgs.writeText "${u.name}-authorized_keys" ''
-        ${concatStringsSep "\n" u.openssh.authorizedKeys.keys}
-        ${concatMapStrings (f: readFile f + "\n") u.openssh.authorizedKeys.keyFiles}
-      '';
+      source =
+        let inherit (u.openssh.authorizedKeys) keys keyFiles; in
+        assert !(lib.any (lib.hasInfix "\n") keys);
+        pkgs.writeText "${u.name}-authorized_keys" ''
+          ${concatStringsSep "\n" keys}
+          ${concatMapStrings (f: readFile f + "\n") keyFiles}
+        '';
     };
     usersWithKeys = attrValues (flip filterAttrs config.users.users (n: u:
       length u.openssh.authorizedKeys.keys != 0 || length u.openssh.authorizedKeys.keyFiles != 0
