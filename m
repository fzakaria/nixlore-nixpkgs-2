From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't update settings after Gnome 40 update
Date: Sun, 16 May 2021 17:53:26 +0000
Message-ID: <123265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123265
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
```
[amidon@kea-laptop:~]$ dconf read /org/gnome/shell/enabled-extensions 
['drive-menu@gnome-shell-extensions.gcampax.github.com', 'audio-input-switcher@anduchs', 'audio-output-switcher@anduchs', 'alternate-tab@gnome-shell-extensions.gcampax.github.com', 'sound-output-device-chooser@kgshank.net', 'windowsNavigator@gnome-shell-extensions.gcampax.github.com', 'user-theme@gnome-shell-extensions.gcampax.github.com', 'paperwm@hedning:matrix.org']

[amidon@kea-laptop:~]$ dconf write /org/gnome/shell/enabled-extensions "['drive-menu@gnome-shell-extensions.gcampax.github.com', 'audio-input-switcher@anduchs', 'audio-output-switcher@anduchs', 'alternate-tab@gnome-shell-extensions.gcampax.github.com', 'sound-output-device-chooser@kgshank.net', 'windowsNavigator@gnome-shell-extensions.gcampax.github.com', 'user-theme@gnome-shell-extensions.gcampax.github.com', 'paperwm@hedning:matrix.org']"
error: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit dconf.service not found.
```
Note that the dconf key can be read fine, just not updated.

This can be reproduced with GUI tools as well. For example `gnome-extensions-app` is unable to change the status of extensions. The `dconf-editor` tool appears to update settings but after exiting and restarting the old value is still in place. 

I'm particularly interesting in the active gnome-shell extensions because I need to disable the `windowsNavigator` extension to work aound the problems with the overview freezing, but this is also more generic. I can't change most settings in `gnome-control-center` or `gnome-tweaks`. I suspect this is also why I keep seeing the Tour dialog every time I log in.

**Expected behavior**
The key should have been updated. 

**Screenshots**
The shell commands illustrate the problem well.

**Additional context**
I can't think of any other context that would be helpful.

**Notify maintainers**
I'm mentioning the Gnome team members since they seem the most likely to be able to help.
@hedning @jtojnar @dasj19 @maxeaubrey 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[root@kea-laptop:/home/amidon]# nix-shell -p nix-info --run "nix-info -m" 
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/y2g5n52pljrmi7sy771njs1s8n58fjz3-bash-interactive-4.4-p23-dev
copying path '/nix/store/y2g5n52pljrmi7sy771njs1s8n58fjz3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 21.05pre289339.83d907fd760 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05pre289339.83d907fd760, nixos-stable-19.09.1282.e6d584f6dd2, nixos-unstable-20.03pre201996.41d921292e9"`
 - channels(amidon): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123265
