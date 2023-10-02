From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nginx` does not provide `man` output
Date: Mon, 02 Oct 2023 20:59:57 +0000
Message-ID: <258658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258658
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I would prefer `nginx` package to install man pages in some form.

### Steps To Reproduce

```
$ nix shell nixpkgs#nginx
$$ man nginx
No manual entry for nginx
```

### Expected behavior

The command should show manpage from `man/nginx.8` shipped in release tarball.

### Additional context

I tried a trivial implementation, but it seems to be entangled with `openresty`: https://github.com/NixOS/nixpkgs/pull/258652 . Would be nice to make `nginx` derivation more amenable to such changes without the breakage.

### Notify maintainers

@fpletz @ajs124 @RaitoBezarius

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20231002.5bdf9ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/run/current-system/sw/share/nixos-flakes/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258658
