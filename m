From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg: should not use rtmpdump by default
Date: Tue, 19 Oct 2021 22:36:28 +0000
Message-ID: <142260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142260
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ffmpeg as packaged in nixpkgs has problems when streaming to an RTMP endpoint, described here: https://trac.ffmpeg.org/ticket/7547

This problem goes away with this overlay:

```nix
(self: super: { # https://trac.ffmpeg.org/ticket/7547
  ffmpeg-full = super.ffmpeg-full.override {
    rtmpdump = null;
  };
})
```

Homebrew no longer passes --enable-librtmp for this reason: Homebrew/homebrew-core#73396, Homebrew/homebrew-core#73619

### Steps To Reproduce
Steps to reproduce the behavior: see https://trac.ffmpeg.org/ticket/7547

### Notify maintainers
@codyopel

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3801.83667ff60a8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(ash): `"home-manager-21.05, nixos-unstable-21.11pre323695.9aeeb7574fb"`
 - channels(root): `"nixos-21.05.3801.83667ff60a8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142260
