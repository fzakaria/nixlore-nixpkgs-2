From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Wed, 16 Sep 2020 14:47:13 +0000
Message-ID: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `boot.initrd.network.ssh.hostKeys` option expects the host key file to be available on the target machine, since the initrd is apparently built there in an activation script. I say target machine, because I'm using morph to deploy servers and the host keys to be baked into the initrd are available locally.

This is a regression from the previous behaviour with dropbear.

**To Reproduce**
Steps to reproduce the behavior:
1. Setup morph
2. Set up `boot.initrd.network.ssh` with specific host keys
3. `morph deploy default.nix boot`

**Expected behavior**
I should not have to upload the hostkeys to the target machine in order to build the initrd.

**Additional context**
```
❯ morph deploy default.nix boot --on="ganymede.example.com"
Selected 1/4 hosts (name filter:-3, limits:-0):
	  0: ganymede.example.com (secrets: 4, health checks: 0, tags: )

/nix/store/cx9b21g322ir7qh9v094zc0bnqhx425p-morph
nix result path: 
/nix/store/cx9b21g322ir7qh9v094zc0bnqhx425p-morph

Pushing paths to ganymede.example.com (@ganymede.example.com):
	* /nix/store/zi5m1p9qqs43gkv0ad0vgpz7595qpv4x-nixos-system-ganymede-20.09pre-git

Executing 'boot' on matched hosts:

** ganymede.example.com
updating GRUB 2 menu...
cp: cannot stat '/home/hexa/git/hexa/nixos-servers/config/secrets/machines/ganymede/initrd/ssh_host_ed25519_key': No such file or directory
failed to create initrd secrets: No such file or directory
Error while activating new configuration.
❯ ls -l /home/hexa/git/hexa/nixos-servers/config/secrets/machines/ganymede/initrd/ssh_host_ed25519_key
.rw-r--r-- 399 hexa 13 Sep  2:21 /home/hexa/git/hexa/nixos-servers/config/secrets/machines/ganymede/initrd/ssh_host_ed25519_key
```
**Notify maintainers**

@emilazy

**Metadata**
release-20.09 (ee27689215939c8b6a0f239c44cc1d753a9ba341)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: boot.initrd.networking.ssh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98100
