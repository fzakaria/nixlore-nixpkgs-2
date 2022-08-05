From: "Panadestein" <Panadestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot launch Nyxt 2.2.4 web browser
Date: Fri, 05 Aug 2022 10:05:13 +0000
Message-ID: <185219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185219
X-GitHub-Login: Panadestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A fresh installation of Nyxt 2.2.4 crashes at startup, and throws a Lisp debugger.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add nyxt to `environment.systemPackages`
2. Launch nyxt from the command line
3. The following error is thrown:
    ```
     $ nyxt --verbose
    Arguments parsed: (VERBOSE T URLS NIL) and NIL
    <INFO> [11:48:36] nyxt start.lisp (listen-or-query-socket) -
    Listening to socket "/run/user/1000/nyxt/nyxt.socket".
    Nyxt version 2.2.4
    <DEBUG> [11:48:36] nyxt start.lisp (load-lisp unsafe-load) -
    Lisp file "/home/loren/.config/nyxt/auto-config.lisp" does not exist.
    <DEBUG> [11:48:36] nyxt start.lisp (load-lisp unsafe-load) -
    Lisp file "/home/loren/.config/nyxt/init.lisp" does not exist.
    <DEBUG> [11:48:36] nyxt gtk.lisp (ffi-initialize gtk-browser) -
    Initializing GTK Interface
    fatal error encountered in SBCL pid 794764 tid 794875:
    SIGABRT received.

    Welcome to LDB, a low-level debugger for the Lisp runtime environment.
    ldb>
    ```
### Expected behavior
I expect Nyxt to open normally.

### Notify maintainers
@nlewo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon), 22.11pre397509.168d1c57890`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(loren): `""`
 - channels(root): `"nixos, nixos-unstable, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185219
