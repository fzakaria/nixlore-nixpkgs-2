From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE audio control tray icon is gone when using pipewire
Date: Mon, 29 Mar 2021 19:30:10 +0000
Message-ID: <117966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117966
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I switched from `pulseaudio` to `pipewire` on KDE. But the audio control tray icon is gone. Media keys don't work either.
Note that `pavucontrol` can adjust audio volume and switching devices without issue. Audio output is also fine.

Not sure it's an issue from KDE or pipewire side.

Here is my configuration:
```
  security.rtkit.enable = true; # Better installed with pipewire.
  services.pipewire = {
    enable = true;
    media-session.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
```
`pipewire.service` and `pipewire-media-session.service` are both running. The latter one has some error but still running as well.
```
Mar 29 11:06:38 invar pipewire-media-session[25853]: oFono: Registering Profile /Profile/ofono failed
Mar 29 11:06:38 invar pipewire-media-session[25853]: hsphfpd: Registering application /Profile/hsphfpd/manager failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Enable X11 and KDE.
2. Add sound configuration above.
3. `nixos-rebuild test`, log out and re-log in.
4. The audio icon in system tray is gone. Media keys don't work any more.

**Expected behavior**
Audio control from KDE and media keys all work.

**Screenshots**
![image](https://user-images.githubusercontent.com/14816024/112889215-eeac4d00-9107-11eb-93e4-86730285ef19.png)

**Additional context**
Also mentioned in https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-797040280

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.106, NixOS, 21.05.20210319.f5e8bdd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210317_8a5203d`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73"`
 - channels(oxa): `"home-manager"`
 - nixpkgs: `/nix/store/mz372xs1z8r6b3337zs0qxkg0ffrbnn3-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- pipewire
- plasma5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117966
