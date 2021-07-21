From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire doesn't see Intel HD audio Alsa PCM devices
Date: Wed, 21 Jul 2021 18:59:25 +0000
Message-ID: <130970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130970
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using pipewire with pulse support (`pulse.enable = true`) there are no inputs or outputs visible in `pavucontrol` (or any other pulse-only application) for my _Intel Cannon Point-LP High Definition Audio Controller_. However, the card itself is visible, properly named and has "Play HiFi quality music" profile available.

The card itself is also detected and properly set up by Alsa (speaker-test  works, alsamixer shows all the knobs) so this is likely an issue between Alsa and pipewire.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable Pipewire (as per https://nixos.wiki/wiki/PipeWire)
2. Open `pavucontrol`
3. the card is there in the "Configuration" tab but no inputs or outputs are available

**Expected behavior**
The card works out-of-the-box as it does with Pulse-only setup; Multiple inputs and outputs (including analog and HDMI) are available in `pavucontrol` and applications can play and record sound using those inputs and outputs.

**Additional context**
Pipewire correctly detects and sets up other sound devices such as TB Dock with Analog audio, USB headsets and Bluetooth headsets. Only the Intel HD audio doesn't work.

This is in Pipewire logs:
```
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,5
 '0001.hw:sofhdadsp,5': playback open failed: No such file or directory
 adapter 0x562e59adf930: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,4
 '0001.hw:sofhdadsp,4': playback open failed: No such file or directory
 adapter 0x562e59ae9170: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,3
 '0001.hw:sofhdadsp,3': playback open failed: No such file or directory
 adapter 0x562e59aeff50: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp
 '0001.hw:sofhdadsp': playback open failed: No such file or directory
 adapter 0x562e59af6d40: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp
 '0001.hw:sofhdadsp': capture open failed: No such file or directory
 adapter 0x562e59afe130: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,6
 '0001.hw:sofhdadsp,6': capture open failed: No such file or directory
 adapter 0x562e59b04e10: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,5
 '0001.hw:sofhdadsp,5': playback open failed: No such file or directory
 adapter 0x562e59a8c1d0: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,4
 '0001.hw:sofhdadsp,4': playback open failed: No such file or directory
 adapter 0x562e59b1eab0: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,3
 '0001.hw:sofhdadsp,3': playback open failed: No such file or directory
 adapter 0x562e59b16a20: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp
 '0001.hw:sofhdadsp': playback open failed: No such file or directory
 adapter 0x562e59abb9c0: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp
 '0001.hw:sofhdadsp': capture open failed: No such file or directory
 adapter 0x562e59a6cb40: can't get format: No such file or directory
 usage: node.name=<string>
 ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM 0001.hw:sofhdadsp,6
 '0001.hw:sofhdadsp,6': capture open failed: No such file or directory
 adapter 0x562e59a73970: can't get format: No such file or directory
 usage: node.name=<string>
 alsa-pcm hw:1: snd_pcm_drop No such device
 hw:1: close failed: No such device
 alsa-pcm hw:1: snd_pcm_drop No such device
 hw:1: close failed: No such device
 alsa-pcm hw:1: snd_pcm_drop No such device
 hw:1: close failed: No such device
```
The ` usage: node.name=<string>`  lines suggest that this _might_ be a configuration issue rather than an upstream bug but my experience with Pipewire is extremely limited so this is just a guess.

Alsa devices:
```
% aplay -l
**** List of PLAYBACK Hardware Devices ****
card 0: sofhdadsp [sof-hda-dsp], device 0: HDA Analog (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 1: HDA Digital (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 3: HDMI1 (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 4: HDMI2 (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 5: HDMI3 (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 1: USB [ThinkPad Thunderbolt 3 Dock USB], device 0: USB Audio [USB Audio]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
    
% arecord -l
**** List of CAPTURE Hardware Devices ****
card 0: sofhdadsp [sof-hda-dsp], device 0: HDA Analog (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 1: HDA Digital (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 6: DMIC (*) []
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: sofhdadsp [sof-hda-dsp], device 7: DMIC16kHz (*) []
  Subdevices: 1/1
card 1: USB [ThinkPad Thunderbolt 3 Dock USB], device 0: USB Audio [USB Audio]
  Subdevices: 0/1
  Subdevice #0: subdevice #0
```
Pipewire list of outputs:
```
% pw-link -o
Midi-Bridge:Midi Through:(capture_0) Midi Through Port-0
v4l2_input.pci-0000_00_14.0-usb-0_8_1.0:out_0
v4l2_input.pci-0000_00_14.0-usb-0_8_1.2:out_0
alsa_output.usb-Lenovo_ThinkPad_Thunderbolt_3_Dock_USB_Audio_000000000000-00.analog-stereo:monitor_FL
alsa_output.usb-Lenovo_ThinkPad_Thunderbolt_3_Dock_USB_Audio_000000000000-00.analog-stereo:monitor_FR
alsa_input.usb-Lenovo_ThinkPad_Thunderbolt_3_Dock_USB_Audio_000000000000-00.mono-fallback:capture_MONO
PulseAudio Volume Control:monitor_MONO
```
This issue is somewhat similar to #128925 and #128893 in terms of "audio devices gone" but in my case there is no direct issue with Alsa or "pure" Pulseaudio. The problem only manifests with Pipewire.

**Notify maintainers**
@jtojnar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.14-lqx2, NixOS, 21.11pre302501.b59c06dc92f (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos-21.11pre302615.967d40bec14, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
 - pipewire
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130970
