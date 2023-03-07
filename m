From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter: Enabling rt-scheduler fails
Date: Tue, 07 Mar 2023 04:26:16 +0000
Message-ID: <219926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219926
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It fails with the `Failed to set RT scheduler: Cannot invoke method; proxy is for the well-known name org.freedesktop.RealtimeKit1 without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag` message. I have rtkit enabled because of pipewire.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable rtkit
2. Enable the rt-scheduler experimental feature of gnome-shell
```
xserver.desktopManager.gnome.extraGSettingsOverridePackages = [ pkgs.gnome.mutter ];
				extraGSettingsOverrides = ''
					[org.gnome.mutter]
					experimental-features=['rt-scheduler']
				'';
			};
```
3. Get the error message upon reboot.

### Expected behavior
It works.

### Notify maintainers
@jtojnar @bobby285271 @maxeaubrey (no idea how to ping the rest)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.2-zen1, NixOS, 23.05 (Stoat), 23.05pre460365.3c5319ad3aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(l911p): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219926
