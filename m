From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: fix audio driver loading
Date: Sat, 04 Sep 2021 12:23:49 +0000
Message-ID: <136048.c912965324@nixpkgs.nixlore.dev>
In-Reply-To: <136048@nixpkgs.nixlore.dev>
References: <136048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136048#issuecomment-912965324
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/stable/#chap-reviewing-contributions

* playing and recording audio works fine with this commit
* tested after rebasing the commit onto the current unstable channel commit (8a2ec31e224)
* tested with ALSA and with PulseAudio backend
* tested with NixOS 21.05 as VirtualBox guest

As a thought about https://github.com/NixOS/nixpkgs/issues/123851#issuecomment-845579963

> This may not be the *right* thing to do, but it works.

We're patching a couple of library paths in the `prePatch` phase, and VirtualBox developers might decide to change the load commands of more of those in the future.  My intuition says there might be a way to tell VirtualBox about a set of directories where it should search for its libraries.  Adding the paths of `alsa-lib` and `libpulseaudio` to that set instead of patching that full paths into the load commands should make `RTLdrLoadSystemEx` happy then.  However, I'm no expert in this regards -- maybe `patchelf` can help here, or some option for the compiler or linker.

Nevertheless, I recommend this commit to be merged so VirtualBox audio gets fixed.
