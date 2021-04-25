From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Sun, 25 Apr 2021 04:22:19 +0000
Message-ID: <120577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Applications like `mpv` and `obs-studio` require srt support in ffmpeg in order to listen/call on the srt (secure reliable transport) protocol.

Rather than have `obs-studio` and `mpv` pull in `ffmpeg-full` where this is enabled by default via https://github.com/NixOS/nixpkgs/pull/91697/commits/47801afc3d342907fc00ea4467d23af636c4a3c, we should simply enable srt by default in the base ffmpeg.

There are probably other applications that require srt at runtime that go unmentioned, this will only grow in the future.

Based upon: https://github.com/NixOS/nixpkgs/commit/47801afc3d342907fc00ea4467d23af636c4a3c4
Relates to: https://github.com/NixOS/nixpkgs/pull/116173

## Test my changes

This will compile mpv, with my ffmpeg changes and succeed when ran.
`nix run github:matthewcroughan/nixpkgs/ffmpeg-srt#mpv-unwrapped -- 'srt://0.0.0.0:9000?mode=listener'`

Whereas, this will use the master branch hash at the time of writing and will fail when ran, as ffmpeg doesn't have srt enabled.
`nix run github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#mpv-unwrapped -- 'srt://0.0.0.0:9000?mode=listener'`

##### Example of failure
```
❯ sudo nix --builders ssh://matthew@swordfish run nixpkgs#mpv-unwrapped -- 'srt://0.0.0.0:9000?mode=listener'
[ffmpeg] Protocol not found. Make sure ffmpeg/Libav is compiled with networking support.
Failed to open srt://0.0.0.0:9000?mode=listener.
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120577
base-commit: 792a27b18810a6ff106a9b5d2cd1cb8d3f16cd2f
