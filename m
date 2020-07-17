From: "Mesabloo" <Mesabloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audio USB adapter does not work with pulseaudio
Date: Fri, 17 Jul 2020 08:38:30 +0000
Message-ID: <93335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93335
X-GitHub-Login: Mesabloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running NixOS 20.03, I haven't been able to make my USB sound card adapter work. Everything seems to be correctly recognized in `pavucontrol`, but the sound played from the USB adapter is very very slow. It also seems to affect video playback speed on `brave`.

**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOS 20.03
2. add
    ```nix
    sound.enable = true;
    hardware.pulseaudio = {
      enable = true;
      support32Bit = true;
      package = pkgs.pulseaudioFull;
    };
    ```
    to your `/etc/nixos/configuration.nix`
3. Plug-in a USB sound card (might be relevant to include the [reference of my product](https://www.amazon.com/UGREEN-External-Converter-Adapter-Desktops/dp/B06XP5R449/ref=sr_1_5?crid=2XE1D19ERP60J&dchild=1&keywords=ugreen+usb+audio+adapter&qid=1594972532&sprefix=ugreen+usb%2Caps%2C318&sr=8-5))

**Expected behavior**
The sound outputted has a normal speed and is audible.

**Screenshots**
Working as expected when the jack is selected in `pavucontrol`: https://imgur.com/a/h80pTyC
Not working as expected when the USB adapter is selected in `pavucontrol`: https://imgur.com/a/Pst09BC

**Additional context**
On an old NixOS installation (I believe was NixOS 19.03, linux kernel 4.19), the USB sound card adapter worked as expected. I haven't been able to pinpoint exactly when (what version) it stopped working.
The adapter has no problem, as it is working on Windows, on my phone, and on my old Manjaro setup (which I overwrote for NixOS) running the 5.4 linux kernel with pulseaudio. I believe this is a NixOS-only problem related to the `pulseaudio` package.
Downgrading the linux kernel to 4.19 (this was the kernel of my old NixOS installation) does not help. Reintroducing the working configuration with channel updates (19.03 -> 20.03) make the bug appear on the previously working configuration.
There are no errors regarding `pulseaudio` in `journalctl` and `dmesg` reports a correctly registered USB audio interface.

I include my [`/etc/nixos/configuration.nix`](https://pastebin.com/dGpWmx6F) cleaned (without any comments), if it can be of any help.
I also include my [`/etc/nixos/hardware-configuration.nix`](https://pastebin.com/5jBvHsVJ).
My [`home-manager`](https://github.com/rycee/home-manager) can be found [here](https://github.com/mesabloo/nix-config) if needed (those are the files that go in `~/.config/nixpkgs`).

**Metadata**
Result of `nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.7, NixOS, 20.03.2491.6a00eba02a3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(mesabloo): `"home-manager, nixos-unstable-20.09pre233323.dc80d7bc4a2, nixpkgs-20.09pre233849.1d801806827"`
 - channels(root): `"home-manager, nixos-20.03.2491.6a00eba02a3, nixos-unstable-20.09pre233323.dc80d7bc4a2"`
 - nixpkgs: `/home/mesabloo/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- pulseaudio
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93335
