From: "Twiggeh" <Twiggeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: direnv doesn't install completely (shell is not hooked)
Date: Wed, 03 May 2023 10:58:52 +0000
Message-ID: <229645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229645
X-GitHub-Login: Twiggeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi I am uncertain whether this is intended behavior or not, excuse me if I am reporting something that is behaving the way its supposed to.

When using direnv `nix-shell -p direnv`, it installs direnv, but it does [not hook the shell as per installation instructions](https://direnv.net/docs/hook.html), making it not do the thing its supposed to.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p direnv
2. cd <into directory with a .envrc>
3. direnv allow // nothing happens because the hook is missing

### Expected behavior
That the installation processes would be complete without me needing to manually run `eval "$(direnv hook bash)"`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Mic92 @flokli @jfroche @zimbatm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 23.05 (Stoat), 23.05.20230411.5a156c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(albert): `""`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229645
