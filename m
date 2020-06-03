From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulseaudio bluetooth audio device profile always set to the highest priority profile after reconnect
Date: Wed, 03 Jun 2020 13:55:56 +0000
Message-ID: <89410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89410
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When the audio profile is set to a bluetooth audio device through pactl, the audio profile is not automatically set when the device reconnects. E.g. I run "pactl set-card-profile 0 headset_head_unit", the profile is correctly set and working, until the device disconnects. Upon reconnect, the profile with the highest priority is set regardless of the last profile set to the device, in my case a2dp_sink_sbc. Sometimes it works the first time the device is connected/reconnected, but any further reconnect breaks it.
Additionally, the automatic profile switching from A2DP to HSP/HFP when needed, which is supposed to work when module-bluetooth-policy is loaded with the parameter "auto_switch=2" doesn't work at all and the profile is always set to A2DP even when microphone is requested (e.g. Google Meet is started in a browser and trying to join a meeting).

This started to be an issue in NixOS 20.03, in 19.09 the audio profile was always retained and after device disconnected and connected again, the profile was set to the last one used before the device disconnected.

**To Reproduce**
Steps to reproduce the behavior:
1. Connect and pair the audio device
2. Set the profile to anything other than highest priority profile using pactl set-card-profile <card_index> <profile>
3. Turn off the audio device
4. Turn the audio device back on and wait until it connects
5. Repeat steps 3-4
6. Check the profile with pactl list cards - the active profile is again set to the highest priority profile instead of the last used one.

**Expected behavior**
In the step 6., the profile should be set to the profile set in step 2.

**Additional context**
I was testing it with Jabra Speak 510, both pulseaudio and bluetooth enabled without any special options (pulseaudio with just package = pkgs.pulseaudioFull; and extraModules = [ pkgs.pulseaudio-modules-bt ]; and bluetooth just enabled without any further options). With the exactly same configuration and NixOS 19.09 it works as expected, but doesn't with 20.03.
I'm not really sure if it's fault of pulseaudio, bluetooth or something else.

**Notify maintainers**
@lovek323

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89410
