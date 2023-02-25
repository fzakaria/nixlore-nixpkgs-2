From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher fails to launch Minecraft due to java not finding GLIBC
Date: Sat, 25 Feb 2023 11:23:50 +0000
Message-ID: <218221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218221
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Prism Minecraft launcher, in the `prismlauncher` package, is unable to start Minecraft 1.19.3 (I have not tested other versions but I assume they fail similarly), giving the error
```
Could not start java:
/nix/store/glrwdxbgjwp2r9qszn5zjgkfcini6866-openjdk-17.0.3+7/bin/java: /nix/store/fz33c1mfi2krpg1lwzizfw28kj705yg0-glibc-2.34-210/lib/libc.so.6: version `GLIBC_2.35' not found (required by /nix/store/k88zxp7cvd5gpharprhg9ah0vhz2asq7-gcc-12.2.0-lib/lib/libgcc_s.so.1)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. start prismlauncher
2. try to launch Minecraft

### Expected behavior
Minecraft starts normally

### Screenshots
![image](https://user-images.githubusercontent.com/1901799/221354204-163aa8d3-3ac4-415c-91fa-5295f492a5e9.png)

### Additional context
This is on latest unstable

### Notify maintainers

@Minion3665 @Scrumplex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[taneb@zoro:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05pre456790.988cc958c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - channels(taneb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218221
