From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beets: replaygain gstreamer setup broken on unstable and master
Date: Sun, 31 Jul 2022 08:47:09 +0000
Message-ID: <184175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184175
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using the beets package together with replaygain setting stopped working on unstable and master branches.

### Steps To Reproduce

With the following config:

https://github.com/pimeys/nixos/blob/defa1c79d9c1e917eb864f26e00ecadf568f8ca9/desktop/beets/default.nix#L8

Beets will not launch and just returns an error:

```console
❯ beet
error: replaygain initialization failed: Failed to load GStreamer 1.0: Namespace Gst not available
```

### Expected behavior

Beets should launch correctly without a error.

### Additional context

A workaround to make it work again is to replace the `gstreamer` backend to `command`.

### Notify maintainers

@aszlig @doronbehar @lovesegfault @pjones

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info
copying path '/nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184175
