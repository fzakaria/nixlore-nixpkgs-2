From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome.devhelp is empty
Date: Fri, 24 Feb 2023 21:47:35 +0000
Message-ID: <218091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218091
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing `gnome.devhelp`, the UI is just empty.  https://github.com/NixOS/nixpkgs/issues/247#issuecomment-329415667 indicates that it's probably related to missing `.devhelp2` index files. They seem to be missing everywhere, including `glib`, so it's not possible to look up documentation for say [`g_build_filename`](https://docs.gtk.org/glib/func.build_filename.html).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p gnome.devhelp glib`
2. `devhelp`

Output:

```
** (process:2): WARNING **: 22:40:24.648: Failed to connect to bus: The given address is empty

** (WebKitWebProcess:2): WARNING **: 22:40:24.705: Can't connect to a11y bus: Error receiving data: Connection reset by peer
```

### Expected behavior

It should be possible to browse the documentation of at least `glib`.

### Screenshots

![empty window](https://user-images.githubusercontent.com/2829538/221299179-596673b1-b070-413d-b880-1eb93feb5f59.png)


### Additional context

-

### Notify maintainers

@jtojnar @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.93, NixOS, 22.11 (Raccoon), 22.11.2568.c43f676c938`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218091
