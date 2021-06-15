From: "alsoijw" <alsoijw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway doesn't run dbus. Slowdowns and errors.
Date: Tue, 15 Jun 2021 16:41:33 +0000
Message-ID: <126970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126970
X-GitHub-Login: alsoijw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If dbus is required for the application to work, then this causes either an error when starting them(gnome-terminal), or a long wait for connection (waybar). Adding the line `exec dbus-update-activation-environment --all` to the config solves this problem.

**To Reproduce**
1. Select sway session in GDM
2. Run waybar from config
```
bar {
    swaybar_command waybar
```
3. Run gnome-terminal
```
$ gnome-terminal 
# Error constructing proxy for org.gnome.Terminal:/org/gnome/Terminal/Factory0: Error calling StartServiceByName for org.gnome.Terminal: Timeout was reached
$
```

**Notify maintainers**
@primeos 
@Synthetica9 
@ma27

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.10, NixOS, 21.05.git.574173bb561 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.961.1f91fd10406"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute:
- sway
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126970
