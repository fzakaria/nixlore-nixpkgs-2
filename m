From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Thu, 20 May 2021 09:21:10 +0000
Message-ID: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When I was running older NixOs (I'd say 20.03) on KDE Plasma, it was very easy to plug a bluetooth headset: I just connect it via the icon in the bar, and the sound was automatically moved to bluetooth. In case some applications was stuck on the computer, I could still go into pavucontrol and manually move them easily.

Now, the process is much more complicated. After connecting to the bluetooth, the computer is still blocked on internal output. If I go in pavucontrol, my bluetooth headset appears (BT H2):
![image](https://user-images.githubusercontent.com/2164118/118949442-88021d80-b959-11eb-80e4-f2bfa14481cf.png)

but when I click on it I'm automatically moved back to intern audio:
![image](https://user-images.githubusercontent.com/2164118/118949517-9bad8400-b959-11eb-9cff-b997bdc82e16.png)

Then, I need to kill pulseaudio to be able to select the output:
```
pkill pulseaudio
```
but now my application is not listed anymore in the list:

![image](https://user-images.githubusercontent.com/2164118/118949644-bd0e7000-b959-11eb-9d91-6e5c26041a0f.png)

so I need to refresh my page (here I was playing a youtube video on firefox): now the application appears again, and plugged with BT H2:
![image](https://user-images.githubusercontent.com/2164118/118949815-e3341000-b959-11eb-984a-c6322053eefc.png)

But it's not enough! For some reasons, whenever I reconnect/disconnect my headset (or when I change the output profile), it mutes all outputs:

![image](https://user-images.githubusercontent.com/2164118/118949964-0959b000-b95a-11eb-97c8-cefba73e5b04.png)

so I need to unmute it first to hear some sound:

![image](https://user-images.githubusercontent.com/2164118/118950098-2aba9c00-b95a-11eb-8db3-766c714c8778.png)

and still, this is not enough: the sound has extremely poor quality: usually the bluetooth devices have 2 modes, one for high quality without microphone, and one for low quality but with microphone. Since I upgraded recently to latest unstable (I was on `5ff6700bb82` before, and now I'm on `83d907fd760`), it selects the low quality output, and I can't even change it back: it's written "unavailable" while I had no issues in the last 5 years with this headset... 

![image](https://user-images.githubusercontent.com/2164118/118951134-1f1ba500-b95b-11eb-9b38-e5596a0fb3fe.png)

So now I'm stuck with low quality sound...

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade to latest unstable on KDE Plasma
2. Connect a bluetooth headset
3. Observe that the sound still goes out of the internal card, and that the bluetooth can't be configured to use the high quality A2DP sink. 

**Expected behavior**
I expect a simple "plug and listen" procedure, I expect to be able to change sinks in pavucontrol, I expect to have high quality sound available.

**Additional information**

In my `configuration.nix`, here are some relevant lines:
```
  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio.enable = true;
  # Enable jack support in pulseaudio
  # hardware.pulseaudio.package = pkgs.pulseaudio.override { jackaudioSupport = true; };
  hardware.pulseaudio.package = pkgs.pulseaudioFull;
  # Enable bluetooth
  hardware.bluetooth.enable = true;

  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Use vlc backend instead of gstreamer to have access to pdf in okular
  services.xserver.desktopManager.plasma5.phononBackend = "vlc";
```

**Metadata**
Note that my system is configured to build using commit `83d907fd760`.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-unstable-21.05pre289339.83d907fd760, nixos-21.03pre267299.5ff6700bb82"`
 - channels(me): `"local-nixos-unstable-21.05pre283883.d235056d6d6, home-manager, local-nixpkgs-unstable-21.03pre267409.f5daa8ab31f, nixos-20-03-20.03.3324.929768261a3, test, nixos-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: plasma5, bluetooth, pulseaudio
# a list of nixos modules affected by the problem
module: hardware.bluetooth, hardware.pulseaudio, services.xserver.desktopManager.plasma5
```
@ttuegel @NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123784
