From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ibus-engines.stt: init at unstable-2017-12-30
Date: Sat, 21 May 2022 08:13:35 +0000
Message-ID: <173847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173847
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Accidentally found a [Hackaday article](https://hackaday.com/2018/01/17/speech-recognition-for-linux-gets-a-little-closer/) mentioning ibus-deepspeech in the bookmarks of my RSS feed reader so decided to try it out. Updated stt while at it.

I managed to make the [example from gst-deepspeech](https://github.com/Elleo/gst-deepspeech/pull/20#issuecomment-1133557850) work with upstream audio samples but not with my microphone – perhaps. The ibus engine unfortunately does not seem to do anything for me either.

**Edit:** It must be some issue with the gstreamer pipeline since when I record my voice and play it, it works :
```ShellSession
$ nix-shell -I nixpkgs=$HOME/Projects/nixpkgs -p gst_all_1.gstreamer -p gst-deepspeech --run 'gst-launch-1.0 --messages filesrc location=$PWD/fox.flac ! decodebin ! audioconvert ! audiorate ! audioresample ! deepspeech silence-length=20 ! fakesink | grep -E deepspeech.+text'
TensorFlow: v2.8.0-8-g06c8fea58fd
 Coqui STT: v1.3.0-0-g148fa743
INFO: Created TensorFlow Lite XNNPACK delegate for CPU.
Got message #169 from element "deepspeech0" (element): deepspeech, timestamp=(guint64)18446744073709551615, stream-time=(guint64)18446744073709551615, running-time=(guint64)18446744073709551615, intermediate=(boolean)false, text=(string)"to\ be\ bound\ to\ jumped\ over\ the\ lazy\ dog";
```
Whereas the [pipeline from the ibus engine](https://github.com/Elleo/ibus-deepspeech/blob/3ea7c537e60e3ff66c566355c2b365febc91a91a/engine/engine.py#L45) is way too off:
```ShellSession
$ nix-shell -I nixpkgs=$HOME/Projects/nixpkgs -p gst_all_1.gstreamer -p gst-deepspeech --run 'gst-launch-1.0 --messages pulsesrc ! audioconvert ! audiorate ! audioresample ! deepspeech silence-length=20 ! fakesink | grep -E deepspeech.+text'
TensorFlow: v2.8.0-8-g06c8fea58fd
 Coqui STT: v1.3.0-0-g148fa743
INFO: Created TensorFlow Lite XNNPACK delegate for CPU.
Got message #62 from element "deepspeech0" (element): deepspeech, timestamp=(guint64)18446744073709551615, stream-time=(guint64)18446744073709551615, running-time=(guint64)18446744073709551615, intermediate=(boolean)true, text=(string)"for\ the\ ";
Got message #63 from element "deepspeech0" (element): deepspeech, timestamp=(guint64)18446744073709551615, stream-time=(guint64)18446744073709551615, running-time=(guint64)18446744073709551615, intermediate=(boolean)true, text=(string)"for\ the\ wise";
Got message #64 from element "deepspeech0" (element): deepspeech, timestamp=(guint64)18446744073709551615, stream-time=(guint64)18446744073709551615, running-time=(guint64)18446744073709551615, intermediate=(boolean)true, text=(string)"for\ the\ wise";
Got message #65 from element "deepspeech0" (element): deepspeech, timestamp=(guint64)18446744073709551615, stream-time=(guint64)18446744073709551615, running-time=(guint64)18446744073709551615, intermediate=(boolean)true, text=(string)"for\ the\ wise";
…
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173847
base-commit: 9138be0a4cd1039af054c84a640317fa4e4a5ba1
