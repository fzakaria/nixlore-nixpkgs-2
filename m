From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All audio output devices gone after recent update
Date: Thu, 01 Jul 2021 15:44:17 +0000
Message-ID: <128893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128893
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I just updated my nixpkgs from 33d42ad7cf2769ce6364ed4e52afa8e9d1439d58 to 3a8d7958a610cd3fec3a6f424480f91a1b259185, and found all audio output devices (open the list from KDE tray icon) are gone and of course no sound can be played.

I tried `pulseaudio` and `pipewire`, both of which work for me and now show same empty list after the update.

For `pulseaudio`:
```nix
{
  hardware.pulseaudio.enable = true;
  sound.enable = true;
  users.groups."audio".members = [ "my-user-name" ];
}
```
And user systemd service `pulseaudio.service` reported some errors: (There's no errors before updating nixpkgs)
```
Jul 01 22:28:27 invar systemd[2167]: Started Sound Service.
Jul 01 22:29:12 invar systemd[2167]: pulseaudio.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Jul 01 22:29:24 invar pulseaudio[12343]: Failed to find a working profile.
Jul 01 22:29:24 invar pulseaudio[12343]: Failed to load module "module-alsa-card" (argument: "device_id="0" name="pci-0000_0c_00.1" card_name="alsa_card.pci-0000_0c_00.1" namereg_fail=false tsched=yes fixed_latency_range=no ignore_dB=no deferred>
Jul 01 22:29:27 invar systemd[2167]: Stopping pulseaudio.service...
```
For `pipewire`:
```nix
{
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
```
All user systemd services of `pipewire` are running without errors, but still result in empty audio output device list.

**To Reproduce**
Steps to reproduce the behavior:
1. Choose either `pulseaudio` or `pipewire` configuration above.
2. Login KDE.
3. See a slash on the audio tray icon. Clicking it shows that there is no audio output device.

**Expected behavior**
Should show my audio devices and play sounds.

**Additional context**

Maybe related: #126415 #126416

**Notify maintainers**

@AndersonTorres @petabyteboy @r-burns @lovek323 @jtobin

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.11.20210618.33d42ad (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/store/jc7qnirghr97cvwv84nyxi7iqil0jj8a-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- alsa-utils
- pulseaudio
- pipewire
# a list of nixos modules affected by the problem
module:
- sound
- pulseaudio
- pipewire
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128893
