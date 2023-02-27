From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses is unusable in ld.so.cache (buildFHSUserEnv)
Date: Mon, 27 Feb 2023 00:01:47 +0000
Message-ID: <218534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218534
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When we want a FHS User Env we often want to be able to run commands without LD_LIBRARY_PATH. That requires ldconfig, like buildFHSUserEnvBubblewrap.
But ldconfig builds ld.so.cache only by looking at the declared soname in so objects.

Therefore, the tricks in the ncurses expression to save space (symlinks of postFixup) break this; therefore those ncurses libraries only work through LD_LIBRARY_PATH.

Also, the --with-termlib is required if we want libtinfo.so.5 without the symlink tricks.

### Steps To Reproduce

Try to use ncurses in a buildFHSUserEnvBubblewrap without using LD_LIBRARY_PATH.

### Expected behavior

The ncurses libs are found. That includes libtinfo.so.5 (requires the not provided --with-termlib in expression).



### Additional context
I'm using a FHSUserEnv to build lineageos.

### Notify maintainers

@edolstra @vcunat ?

### Metadata




```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 22.11 (Raccoon), 22.11beta-297654.gfedcba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218534
