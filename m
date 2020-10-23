From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.03 -> 20.09 regression: unable to deploy new (20.09) configuration due to initrd secrets of previous (20.03) configuration
Date: Fri, 23 Oct 2020 12:45:21 +0000
Message-ID: <101462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101462
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When upgrading a server from 20.03 to 20.09 (using nixops), I am unable to deploy the configuration. Instead, the following occurs:

```
homeserv> copying closure...                                                                   
wizynet> closures copied successfully                                                                                                                                                         
homeserv> updating GRUB 2 menu...                                                                                                                                                             
homeserv> 3 blocks                                                                             
homeserv> 3 blocks                                                                             
homeserv> cp: cannot stat '/backup/root/src/wizynet/secrets/dropbear_host_rsa_key': No such file or directory                                                                                 
homeserv> failed to create initrd secrets: No such file or directory                                                                                                                          
```

Note that the `dropbear_host_rsa_key` file doesn't exist anywhere in the configuration I'm deploying!
In fact, that file has never existed on the target machine, it is an artifact of the previous configuration!

You can see this in this configuration change that I was forced to do when upgrading from 20.03 -> 20.09:

```diff
         ssh = {
           enable = true;
-          hostRSAKey = ./secrets/dropbear_host_rsa_key;
+          hostKeys = [ "/etc/secrets-initrd/ssh_host_ed25519_key" ];
           port = 36;
-          authorizedKeys = [ "ssh-rsa (...)" ];
+          authorizedKeys = [ "ssh-ed25519 (...)" ];
+          extraConfig = ''
+            PermitRootLogin without-password
+
+            KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org
+            Ciphers chacha20-poly1305@openssh.com
+            MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com
+
+            ClientAliveInterval 30
+            ClientAliveCountMax 6
+          '';
```

The ed25519 key *does* exist on the target machine, as per the instructions related to the Dropbear -> OpenSSH initrd change.

**Expected behavior**
The new configuration should have been deployed without any errors. It should not have broken because of an unimportant detail of a previously deployed (and working) configuration!

**Screenshots**
See above.

**Additional context**

This appears related to #85418, #84976 and #85563, possibly also #82603.

In #85418, @lopsided98 mentions:
> The initrds for all generations should be generated each time you activate a new configuration.

Is there an explanation why initrd generation was designed this way? As far as I can see, the previous configurations (including initrds) should not be touched when activating new configurations, otherwise there is a risk of breaking rollbacks!

**Notify maintainers**
@lopsided98 @emilazy 

**Metadata**
> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Deploying machine:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.git.4d3d4221cad (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/nixdev/nixpkgs`
```
Target machine:
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:9
 - system: `0`
 - host os: `Linux 5.4.70, NixOS, 20.03.git.e148d43a5f8 (Markhor)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `""`
 - channels(wizeman): `""`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101462
