From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant complains of missing `bluetoothctl`
Date: Sat, 21 Jan 2023 05:18:13 +0000
Message-ID: <211879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211879
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have `home-assistant` configured via the NixOS module with the `bluetooth` component enabled. When I check the logs of Home Assistant, it has a warning log that looks like

```
Logger: root
Source: components/bluetooth/wrappers.py:250 
First occurred: 1:19:17 AM (1 occurrences) 
Last logged: 1:19:17 AM

Could not determine BlueZ version, bluetoothctl not available, assuming 5.51+
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `services.home-assistant`. Config should at least contain
   ```nix
   {
     services.home-assistant = {
       enable = true;
       config = {
         bluetooth = {};
       };
     };
   }
   ```


### Expected behavior
There should be no bluetooth-related warnings

### Additional context
I noticed this when trying to figure out why bluetooth stopped working in my Home Assistant install. I ended up rebooting the whole machine which fixed it. I don't know if giving Home Assistant access to `bluetoothctl` would have changed anything, but at the very least I shouldn't be getting a warning about it.

### Notify maintainers
@fabaff @globin @mweinelt @Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230106.2dea899`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/jkl0nk32sz83k6dm15lm8hqv2ack463w-source`
```

home-assistant itself is patched in from nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211879
