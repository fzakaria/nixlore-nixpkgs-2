From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dovecot utilities not usable from Nix store; must be installed in /etc
Date: Sat, 05 Feb 2022 00:08:16 +0000
Message-ID: <158182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158182
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Basic unprivileged dovecot utility functionality requires dovecot to be installed system-wide.  This makes it impossible to use dovecot utilities without administrator privileges, and makes it impossible for multiple versions of dovecot to coexist on the same machine.  These are core Nix competencies & it's surprising to find them lacking for this package.


### Steps To Reproduce
On a machine without dovecot installed system-wide, try to generate a password hash:
```
$ nix-shell -p dovecot --run "doveadm -c /dev/null pw -p foo"
doveadm(init): Fatal: opendir(/etc/dovecot/modules) failed: No such file or directory
```


### Expected behavior
```
$ nix-shell -p dovecot --run "doveadm -c /dev/null pw -p foo"
{CRYPT}$2y$05$EskrTH1AHHe32GLh7nL9X.jr28KUY.F2/CzvKjfoyG1M0h/KywcCe
```

### Additional context
This is caused by [nixpkgs's own patch](https://github.com/NixOS/nixpkgs/blob/release-21.11/pkgs/servers/mail/dovecot/2.3.x-module_dir.patch) which modifies upstream's module-directory logic to force it to be in /etc.  Just removing this patch makes things work again:

```
$ nix-shell -p 'dovecot.overrideAttrs (_: { patches = []; })' --run "doveadm -c /dev/null pw -p foo"
{CRYPT}$2y$05$czS/oyWodmqA5Rq06y3iie9SyVoteHhfnPOWD1X27kfPfoxNPH3mC
```

This was implemented in 2013 in 93ff42ae9c33b2f507c766ac5b2398cfd287ef30 as a way to allow combining dovecot modules from multiple derivations.  Since 2013, nixpkgs has figured out much better ways to do this (eg: the various withPackages mechanisms).  Dovecot's mechanism needs to be updated to these more recent, better practices.

### Notify maintainers
Maintainers: @fpletz @globin @ajs124
Author of 93ff42ae9c33b2f507c766ac5b2398cfd287ef30: @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158182
