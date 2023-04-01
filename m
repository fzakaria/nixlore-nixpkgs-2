From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow '-p' option to be customized in fetchpatch
Date: Sat, 01 Apr 2023 18:56:09 +0000
Message-ID: <224259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224259
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `-p1` is hardcoded for `bin/filterdiff` and `bin/lsdiff`. This only strips a single directory component of the path. Patches with more components in the path will fail:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchpatch/default.nix

Here is a example which would be fixed by `-p2`:
```
nixpkgs.overlays = [
  (self: super: {
    virglrenderer = super.virglrenderer.overrideAttrs (oldAttrs: {
      patches = [
        (super.fetchpatch {
          url = "https://raw.githubusercontent.com/kjliew/qemu-3dfx/master/virgil3d/MINGW-packages/0001-Virglrenderer-on-Windows-and-macOS.patch";
          sha256 = "sha256-VAJROwat2gWqi2HubHlRR436yS8igiUXzS7ruP6WU5s=";
        })
      ];
    });
  })
];
```

> ```
> applying patch /nix/store/5nrnnidv8dq3ycpyl8jb1an3khwi0gfn-virglrenderer-on-windows.patch
> can't find file to patch at input line 3
> Perhaps you used the wrong -p or --strip option?
> The text leading up to this was:
> --------------------------
> |--- orig/virglrenderer-0.10.4/meson.build      2023-01-02 08:12:17.000000000 -0800
> |+++ src/virglrenderer-0.10.4/meson.build       2023-01-07 00:46:30.802648300 -0800
> --------------------------
> ```



Ability to customize the `-p` option would be greatly appreciated

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224259
