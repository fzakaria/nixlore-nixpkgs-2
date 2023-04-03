From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsclient cannot open display
Date: Mon, 03 Apr 2023 18:48:14 +0000
Message-ID: <224512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224512
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have the Emacs daemon enabled on my system (`services.emacs.enable = true;`). When I log in, I can see that the daemon is running but I am unable to start `emacsclient`:

```console
$ emacsclient -c
Waiting for Emacs...
*ERROR*: Display :0 can’t be opened
```

Restarting the daemon fixes the issue. Is the daemon starting too early and missing some variables from Wayland?

### Steps To Reproduce

Steps to reproduce the behavior:
1. Enable emacs daemon (`services.emacs.enable = true;`)
2. Log in and try to run `emacsclient`

### Expected behavior

`emacsclient` starts:

```console
$ emacsclient -c
Waiting for Emacs...
```

### Notify maintainers

@DamienCassou

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.103, NixOS, 22.11 (Raccoon), 22.11.3265.e2c97799da5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"machines, nixos-22.11, nixos-hardware"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224512
