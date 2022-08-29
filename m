From: "Nervengift" <Nervengift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher unstable failing to start
Date: Mon, 29 Aug 2022 18:55:19 +0000
Message-ID: <188846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188846
X-GitHub-Login: Nervengift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ulauncher fails to start with error message
```console
Traceback (most recent call last):
  File "/nix/store/c6xrr481js22ynm1xq7hsasq2q1556aa-ulauncher-5.12.1/bin/.ulauncher-wrapped", line 28, in <module>
    from ulauncher.main import main
  File "/nix/store/c6xrr481js22ynm1xq7hsasq2q1556aa-ulauncher-5.12.1/lib/python3.10/site-packages/ulauncher/main.py", line 12, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/6vcggmcwn0azvl6wnzls678m3ipapca4-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
Seems like the same issue some other GTK apps also have/had recently. Others seem to have been successful adding gobject-introspection to nativeBuildInputs: https://github.com/NixOS/nixpkgs/issues/186167#issuecomment-1221616955

### Steps To Reproduce
Install and run ulauncher

### Expected behavior
Should start without issues.

### Notify maintainers
@aaronjanse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.61, NixOS, 22.05 (Quokka), 22.05.2676.b9fd420fa53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(clemens): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188846
