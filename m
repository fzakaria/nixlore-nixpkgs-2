From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox 6.1.22 fails to load libpulse.so
Date: Fri, 21 May 2021 01:00:07 +0000
Message-ID: <123851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123851
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pulseaudio backend stopped working with the update of Virtualbox 6.1.18 -> Virtualbox 6.1.22 (ba0da8a076e94ff1119cd46fe58d12c54f9e978b)

Virtualbox 6.1.20 [overhauled the audio device backend](https://www.virtualbox.org/wiki/Changelog), and changed the way libpulse.so is loaded 

**To Reproduce**
Steps to reproduce the behavior:
1. set up a VM with `pulseaudio` as a backend
2. start vm
3. you will get a popup about not being able to start audio backend

**Expected behavior**

Audio works! No Errors!

**Screenshots**

Here is the `VBox.log` for the session. 

```
    00:00:00.941279 HDA: Asynchronous I/O enabled
    00:00:00.941313 Audio: Initializing PulseAudio driver
    00:00:00.941320 audioLoadPulseLib: Failed to load library /nix/store/j8vl05zdjkp62pg23qrqra4dcahc77hg-libpulseaudio-14.2/lib/libpulse.so.0: VERR_INVALID_PARAMETER
    00:00:00.941344 PulseAudio: Failed to load the PulseAudio shared library! Error VERR_INVALID_PARAMETER
    00:00:00.941389 Audio: Initialization of host driver 'PulseAudio' failed with VERR_INVALID_PARAMETER
    00:00:00.941404 VM: Raising runtime error 'HostAudioNotResponding' (fFlags=0x0)
    00:00:00.941411 Console: VM runtime error: fatal=false, errorID=HostAudioNotResponding message="Host audio backend initialization has failed. Selecting the NULL audio backend with the consequence that no sound is audible"
    00:00:00.941509 HDA: Codec reset
    00:00:00.941533 HDA: Reset
```

@svanderburg 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123851
