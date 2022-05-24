From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ffmpeg-full` binaries do not run on x86-64 NixOS
Date: Tue, 24 May 2022 22:19:07 +0000
Message-ID: <174334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174334
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Binaries in `ffmpeg-full` (like `ffmpeg` or `ffprobe`) from master (41cc1d5d9584) fail to run, with an error like:

```
symbol lookup error: /nix/store/qjgj2642srlbr59wwdihnn66sw97ming-glibc-2.33-123/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to run `bin/ffmpeg` from `ffmpeg-full`

### Expected behavior
`ffmpeg` should identify itself, like: `ffmpeg version 4.4.1 Copyright (c) 2000-2021 the FFmpeg developers`

### Additional context
The binaries seem to be linking to `libpthread.so.0` from glibc 2.33: 

```shellsession
$ ldd /nix/store/qnf36n6013pmf5vpn6qkilaj4ccjd4g9-ffmpeg-full-4.4.1/bin/ffmpeg | rg 'libpthread\.so\.0'
        libpthread.so.0 => /nix/store/qjgj2642srlbr59wwdihnn66sw97ming-glibc-2.33-123/lib/libpthread.so.0 (0x00007f09e6f20000)
```

This is unlike the `ffmpeg` (non `-full`) package, which links 2.34:

```shellsession
$ ldd /nix/store/0arxhlwn1w8qfwx4d8i9rd9yh3jmhx4y-ffmpeg-4.4.1-bin/bin/ffmpeg | rg 'libpthread\.so\.0'
        libpthread.so.0 => /nix/store/bvy2z17rzlvkx2sj7fy99ajm853yv898-glibc-2.34-210/lib/libpthread.so.0 (0x00007f458d889000)
```

I can do something like this:

```shellsession
$ LD_PRELOAD='/nix/store/bvy2z17rzlvkx2sj7fy99ajm853yv898-glibc-2.34-210/lib/libpthread.so.0' /nix/store/qnf36n6013pmf5vpn6qkilaj4ccjd4g9-ffmpeg-full-4.4.1/bin/ffmpeg
ffmpeg version 4.4.1 Copyright (c) 2000-2021 the FFmpeg developers
…
```

and `ffmpeg` works, but I don't know if some functionality won't break this way.

### Notify maintainers
@codyopel

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(d): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fn03py5wi8d94hqg6m9wvs4672dqxzls-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174334
