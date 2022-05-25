From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Super+/ is broken in pop-shell, because the pop-launcher is missing from our package
Date: Wed, 25 May 2022 00:12:00 +0000
Message-ID: <174353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174353
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I bring up the pop-shell (gnome extension) launcher with the key `Super+/`, it tries to exec `pop-launcher`, which does not exist. `nix-locate pop-launcher` turns up nothing, so it seems like NixOS is not packaging it properly somehow. This executable being missing makes the launcher not do anything when you type into it.
```
May 24 17:02:01 chonkpad .gnome-shell-wr[2017]: pop-shell: [DEBUG] starting pop-launcher service
May 24 17:02:01 chonkpad .gnome-shell-wr[2017]: pop-shell: [ERROR] failed to spawn pop-launcher: GLib.SpawnError: Failed to execute child process “pop-launcher” (No such file or directory)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. add `gnomeExtensions.pop-shell` to `environment.systemPackages` of a GNOME system
2. enable it in "Extensions" app
3. log out+log back in
4. hit `Super+/`

### Expected behavior

The launcher should do something.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@genofire

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

nixpkgs rev 41ff747f882914c1f8c233207ce280ac9d0c867f
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/store/4hwpsjcdsrvxjibhys9n326agch5a4rd-nixpkgs-src`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174353
