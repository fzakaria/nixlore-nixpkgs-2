From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: You cannot use speech synthesis because the Speech Dispatcher library is missing.
Date: Wed, 09 Aug 2023 19:13:18 +0000
Message-ID: <248179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248179
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Speech Dispatcher library is missing for Firefox, which doesn't look like the case as it is still present here:

https://github.com/NixOS/nixpkgs/blob/011567f35433879aae5024fc6ec53f2a0568a6c4/pkgs/applications/networking/browsers/firefox/wrapper.nix#L19

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Firefox
2. Open a web-app that uses Speech Dispatcher.
3. Ribbon bar with warning will pop-up

### Expected behavior
Speech Dispatcher should work on Firefox

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/113123021/fc10bc55-7752-49a7-bb6e-7a84b0f2a007)

### Additional context
Probably not relevant, but when I launch Firefox from the terminal, here are the logs:
```
$ firefox 
[GFX1-]: vaapitest: ERROR
[GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.

[GFX1-]: Wayland protocol error: warning: queue 7f8f6b0fcb20 destroyed while proxies still attached:

[GFX1-]: Wayland protocol error:   wl_registry@47 still attached

[GFX1-]: Wayland protocol error: warning: queue 7f8f6b003fd0 destroyed while proxies still attached:

[GFX1-]: Wayland protocol error:   wl_registry@65 still attached
```

### Notify maintainers
@lovesegfault 
@mweinelt 
(last three contributors to Firefox `wrapper.nix`)
@flokli
@amjoseph-nixpkgs 
@austinbutler 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.05 (Stoat), 23.05.2613.011567f35433`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(ashvith): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248179
