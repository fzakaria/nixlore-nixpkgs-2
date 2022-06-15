From: "Heliumrich" <Heliumrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broadcom_sta still fails to build (again, again) on kernel 5.18
Date: Wed, 15 Jun 2022 20:26:54 +0000
Message-ID: <177798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177798
X-GitHub-Login: Heliumrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building `broadcom_sta` fails when rebuilding system configuration.

### Steps To Reproduce
`boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];`

### Expected behavior
System configuration should build successfully with `broadcom_sta` on kernel 5.18

### Screenshots
[err.txt](https://github.com/NixOS/nixpkgs/files/8912819/err.txt)
```
[...]
error: builder for '/nix/store/i2nsm53ln23dllrmxgf6cn3zrpan0h6y-broadcom-sta-6.30.223.271-5.18.3.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/qms8zvindb6d6i5ssavjw4zwswynl7sj-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q2wll0bn3xys3z807d1c5dzbhkh559ss-linux-5.18.3-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0kzp40rnjf1lrixm5jqz9y7szfnwgx0s-nixos-system-Niels-NixOS-22.05.915.9ff91ce2e4c.drv' failed to build
```

### Additional context
This appears to be a repetition of #177480 and #166035.
#177243 doesn't seem to be enough ?

I'm still on 21.11, can upgrade cleanly with its channel, but this happens when I try to rebuild after switching to 22.05 channel
(I did sudo nix-channel --update multiple times)

I'm still on kernel 5.17, but in my configuration.nix, I use the latest one, so I'm trying to upgrade to 5.18

I tried to use the arch patch (for 5.18, not for 5.17) talked about on #177480 but it still doesn't work, didn't checked if the error is the same though

### Notify maintainers
There are no current maintainers.

### Metadata
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.17.11, NixOS, 21.11 (Porcupine), 21.11.337851.9227bbe4315`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-22.05.915.9ff91ce2e4c"`
 - channels(niels): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177798
