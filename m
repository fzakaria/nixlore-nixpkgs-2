From: "tylerlevine" <tylerlevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack fails to install on Mac OS Monterey
Date: Fri, 11 Mar 2022 03:20:44 +0000
Message-ID: <163643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163643
X-GitHub-Login: tylerlevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Slack fails to install on Mac OS Monterey
When attempting to install `slack`, installation fails with the following error:
```
error: builder for '/nix/store/639ij43y08kbs7jp1x5nghg6sxzyad36-slack-4.23.0.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/1yxab68y3xf40gcia6zv3vbm7cvb0fsh-Slack-4.23.0-macOS.dmg
       > source root is Slack.app
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > installing
       > 2022-03-11 00:28:14.960 defaults[22350:333172] Unexpected argument YES; leaving defaults unchanged.
       For full logs, run 'nix log /nix/store/639ij43y08kbs7jp1x5nghg6sxzyad36-slack-4.23.0.drv'.
```
As noted in https://github.com/NixOS/nixpkgs/pull/125051#discussion_r815383229, the call to `/usr/bin/defaults` is incorrectly using a capital B in the `-Bool` flag. It should be `-bool`.

The error coming from the `installPhase` matches the error when running the same `/usr/bin/defaults` command by itself:
```
/usr/bin/defaults write com.tinyspeck.slackmacgap SlackNoAutoUpdates -Bool YES
2022-03-10 19:19:44.223 defaults[26087:398919] Unexpected argument YES; leaving defaults unchanged.
```
I searched for an existing issue which reports this, but didn't find any (aside from the comment linked earlier).

### Steps To Reproduce
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-env -iA nixpkgs.slack
installing 'slack-4.23.0'
this derivation will be built:
  /nix/store/iflxk2dkbkjmdkffryqlkjsq654yy2nl-slack-4.23.0.drv
these 2 paths will be fetched (0.07 MiB download, 0.19 MiB unpacked):
  /nix/store/cn1kqfrayyc64vczry86a9q90yir6wvn-lzfse-1.0
  /nix/store/w8qn8lvm461n8g1n8zqlx25fcfdn602z-undmg-1.1.0
copying path '/nix/store/cn1kqfrayyc64vczry86a9q90yir6wvn-lzfse-1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w8qn8lvm461n8g1n8zqlx25fcfdn602z-undmg-1.1.0' from 'https://cache.nixos.org'...
building '/nix/store/iflxk2dkbkjmdkffryqlkjsq654yy2nl-slack-4.23.0.drv'...
unpacking sources
unpacking source archive /nix/store/1yxab68y3xf40gcia6zv3vbm7cvb0fsh-Slack-4.23.0-macOS.dmg
source root is Slack.app
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
2022-03-11 03:10:56.193 defaults[26009:394028] Unexpected argument YES; leaving defaults unchanged.
error: builder for '/nix/store/iflxk2dkbkjmdkffryqlkjsq654yy2nl-slack-4.23.0.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/1yxab68y3xf40gcia6zv3vbm7cvb0fsh-Slack-4.23.0-macOS.dmg
       > source root is Slack.app
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > installing
       > 2022-03-11 03:10:56.193 defaults[26009:394028] Unexpected argument YES; leaving defaults unchanged.
       For full logs, run 'nix log /nix/store/iflxk2dkbkjmdkffryqlkjsq654yy2nl-slack-4.23.0.drv'.
```
### Expected behavior
Slack is installed successfully.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(tyler): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163643
