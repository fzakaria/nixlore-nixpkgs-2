From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logseq: cannot export the graph
Date: Tue, 01 Nov 2022 19:52:38 +0000
Message-ID: <199035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199035
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When exporting the graph, logseq throws a permission exception.

```
Error occurred in handler for 'export-publish-assets': [Error: EACCES: permission denied, open '/tmp/export/static/css/export.css'] {
  errno: -13,
  code: 'EACCES',
  syscall: 'open',
  path: '/tmp/export/static/css/export.css'
}
```

### Steps To Reproduce
Steps to reproduce the behavior:

1. Start a new graph
2. Write a few pages
3. Make them public ([documentation](https://docs.logseq.com/#/page/publishing%20(desktop%20app%20only)))
4. Export the graph

### Expected behavior

The graph should successfully export and opening it should show a read-only view of the graph. The logseq documentation itself is an example thereof.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Bug was first reported in the original repo https://github.com/logseq/logseq/issues/6880

When running the AppImage with `appimage-run` it's fine because it's extracted into `~/.cache/`, but when the app is in `/nix/store` then it won't work because of the read-only status. I tested the flatpak version because I suspected the same problem would occur, but the directories are mounted read-write in a read-only volume.

So, 2 options exist as I see it:

 - fix it upstream, but I don't know Clojure nor Electron
 - start the AppImage with `appimage-run` instead of extracting it

### Notify maintainers

@weihua-lu 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.3389.9cac4585028`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199035
