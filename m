From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Tue, 28 Sep 2021 22:10:57 +0000
Message-ID: <137069.c929662633@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#issuecomment-929662633
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using  `amd64-linux` build machines I can build `python38Package.tensorflow` for both `amd64-linux` and also for `aarch64-linux` using emulation and a command like
```
nix build .#defaultPackage.aarch64-linux
```
as part of a flake with `nixpkgs` from this PR (c29885ef82a607a0009fe502c6a8ac3f0bc18b70).

Unfortunately I found that `aarch64-linux` build under emulation unreliable. It went through only on the second try one system and it's always failing on the other system I tried it on (CI). The error I get is always the same though, even including the wrong hash I get.

```
[...]
tensorflow> INFO: Analyzed 2 targets (419 packages loaded, 20828 targets configured).
tensorflow> INFO: Found 2 targets...
tensorflow> 
tensorflow> INFO: Elapsed time: 564.706s
tensorflow> INFO: 0 processes.
tensorflow> INFO: Build completed successfully, 0 total actions
tensorflow> INFO: Build completed successfully, 0 total actions
tensorflow> @nix { "action": "setPhase", "phase": "installPhase" }
tensorflow> installing
error: hash mismatch in fixed-output derivation '/nix/store/ddg68niqgh1zimwb9qqi2hisncr1q3fv-tensorflow-2.6.0-deps.tar.gz.drv':
         specified: sha256-uluy/WfgttsYqoUb+YhYMkMBOKblKeR643pcHWyxNwk=
            got:    sha256-PryC8pnWd4jf97dusb0rnPjcbXWiI4btXlJK4T6x2IM=
error: 1 dependencies of derivation '/nix/store/h61vdfpn08bz4l9fxhvfld3alhv8l8lz-tensorflow-2.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0fryb5p9hijc2lp6a5hqf9ay65ydhmxk-python3.8-tensorflow-2.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aw1fvr3pdclf4gdrnz2krhp9fgq4bjnj-python3-3.8.11-env.drv' failed to build
```
Maybe someone knows what's going on here. I hope it's OK I bring this up here.

I'm really happy about @samuela's efforts to move tensorflow forward in `nixpkgs`. As far as I can tell the TensorFlow version currently available in `nixpkgs` is completely unusable because the currently packaged versions of `keras` and `tensorflow` are incompatible.
