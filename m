From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix cross
Date: Fri, 27 Nov 2020 02:15:49 +0000
Message-ID: <105103.r539671518@nixpkgs.nixlore.dev>
In-Reply-To: <105103@nixpkgs.nixlore.dev>
References: <105103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105103#pullrequestreview-539671518
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Before:

```
$ nix build -f . pkgsCross.aarch64-multiplatform.wayland
error: build of '/nix/store/69j04pdvzrjxkf34wfkvc1bhdqkcdssg-wayland-1.18.0-aarch64-unknown-linux-gnu.drv' on 'ssh://whitby' failed: builder for '/nix/store/69j04pdvzrjxkf34wfkvc1bhdqkcdssg-wayland-1.18.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1
builder for '/nix/store/69j04pdvzrjxkf34wfkvc1bhdqkcdssg-wayland-1.18.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1; last 10 log lines:
  Build-time dependency wayland-scanner found: YES 1.18.0
  Program /nix/store/xmkd03p5i7pzjxqvsngyflmlhjl7dmxj-wayland-1.18.0/bin/wayland-scanner found: YES (/nix/store/xmkd03p5i7pzjxqvsngyflmlhjl7dmxj-wayland-1.18.0/bin/wayland-scanner)
  Library m found: YES
  Run-time dependency threads found: YES
  Program nm found: NO
  
  egl/meson.build:14:0: ERROR: Program 'nm' not found
  
  A full log can be found at /build/wayland-1.18.0/build/meson-logs/meson-log.txt
  builder for '/nix/store/69j04pdvzrjxkf34wfkvc1bhdqkcdssg-wayland-1.18.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1
[3 built (1 failed), 58 copied (977.7 MiB), 194.5 MiB DL]
error: build of '/nix/store/69j04pdvzrjxkf34wfkvc1bhdqkcdssg-wayland-1.18.0-aarch64-unknown-linux-gnu.drv' failed
```

After:
```
$ nix build -f . pkgsCross.aarch64-multiplatform.wayland
[4 built, 34 copied (837.4 MiB), 163.2 MiB DL]
```

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
