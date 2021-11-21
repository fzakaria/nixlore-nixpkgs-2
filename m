From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtmidi: 4.0.0 -> 5.0.0
Date: Sun, 21 Nov 2021 13:05:50 +0000
Message-ID: <146864.c974814288@nixpkgs.nixlore.dev>
In-Reply-To: <146864@nixpkgs.nixlore.dev>
References: <146864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146864#issuecomment-974814288
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146864` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- milkytracker

  12 packages built:

- bambootracker
- csound-qt
- giada
- octavePackages.audio
- opl3bankeditor
- opn2bankeditor
- pianobooster
- polyphone
- ptcollab
- rtmidi
- vcv-rack
- zrythm

---

- [JACK support is currently broken on macOS](https://github.com/thestk/rtmidi/issues/275) in this release, disabled it for now. Fixing it *might* be as simple as replacing `pthread_yield` in [RtMidi.cpp](https://github.com/thestk/rtmidi/blob/84a99422a3faf1ab417fe71c0903a48debb9376a/RtMidi.cpp#L3611) with `pthread_yield_np`, can't test is rn.

- aarch64-darwin is broken since https://github.com/thestk/rtmidi/pull/218, I've left a comment there. Hopefully the PR author has the time to resolve it, otherwise I'll mark it broken on that platform & hope someone with aarch64-darwin access fixes it at some point.

- `milkytracker` is [incompatible with this new version](https://github.com/milkytracker/MilkyTracker/issues/262). Should I remove MIDI support from it? Stall this PR until upstream finds a fix? Keep an `rtmidi_4` package around?
  CC milkytracker maintainer @Zoomulator
