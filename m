From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord update check is not getting disabled on fresh installs
Date: Tue, 17 Jan 2023 08:07:09 +0000
Message-ID: <211197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211197
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `discord` update-check disabler is not able to work if there is no pre-existing config, making it break when someone installs an "old" version. This can happen when discord updates their version, but the update has not yet been merged or fully propagated through the channels.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Delete the `~/.config/discord/settings.json`
2. `nix run nixpkgs/22.11#discord` (This will always use a version that is outdated by the time of writing steps)
3. See the update dialog

### Expected behavior

A config should be created that is empty besides `"SKIP_HOST_UPDATE": true` **OR** a stronger error/warning should be printed that explains how to mitigate. The current oneliner gets lost in the discord "boot" message noise.

### Additional Context

It seems as if a preceeding `echo '{}' > ~/.config/discord/settings.json` is a sufficient workaround after having identified the problem in the first place (which was the quite longer part)

### Notify maintainers

* @MP2E
* @devins2518
* @Artturin
* @Infinidoge

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 23.05 (Stoat), 23.05.20230111.6c8644f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.0pre20230112_eaa20f2`
 - channels(aroemer): `"nixpkgs-21.11"`
 - channels(nmelzer): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211197
