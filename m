From: "TheOPtimal" <TheOPtimal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME and accountsservice are acting up
Date: Sat, 15 Jan 2022 23:39:22 +0000
Message-ID: <155157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155157
X-GitHub-Login: TheOPtimal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GNOME is acting up - ~~system partitions like /boot and / show up in the sidebar~~, no users are detected in the users panel in GNOME Control Center, and partitions don't get automounted.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use [my NixOS configuration](https://gitlab.com/TheOPtimal/nixos-config), this happens on both `optimal-pc` and `optimalbook` configurations
2. Log in to GNOME
3. Watch the mayhem unfold

### Expected behavior
GNOME works normally, my user shows up in GNOME Control Center and partitions are auto-mounted

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I have traced this problem to `accountsservice` - I entered the following commands in GNOME Looking Glass (press Alt+F2 and type `lg`)
```js
u = imports.gi.AccountsService.UserManager.get_default().get_user(imports.gi.GLib.get_user_name())

u.is_local_account()
u.is_system_account()
```
Both `is_local_account` and `is_system_account` returned true - I don't know how this is possible, but it could be the culprit.

### Notify maintainers

`accountsservice` maintainers:
@pSub
GNOME team members:
@hedning
@jtojnar
@dasj19
@maxeaubrey
(Should I add `udisks2` maintainer here?)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155157
