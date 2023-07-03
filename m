From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: giph: does not work with default ffmpeg
Date: Mon, 03 Jul 2023 19:24:45 +0000
Message-ID: <241333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241333
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Recording fails:
```console
$ giph -vvv -g 100x100+0+0 test.gif
...
Unknown input format: 'x11grab'
2023-07-03 21:13:56: ERROR: recording video with ffmpeg failed
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p pkgs.giph`
2. `giph -vvv -g 100x100+0+0 test.gif`

### Expected behavior
Recording works.

### Additional context

Recording works fine, when installed with `giph.override { ffmpeg = ffmpeg-full; }`

### Notify maintainers

@legendofmiracles

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.05 (Stoat), 23.05.1501.0de86059128`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241333
