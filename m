From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Sun, 25 Sep 2022 12:41:32 +0000
Message-ID: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem
I often have to add the `Mathematica_13.1.0_BNDL_LINUX.sh` file to the nix store with `nix-store --add-fixed sha256 ~/mathematica/Mathematica_13.1.0_BNDL_LINUX.sh`. Somehow it gets removed so that I have to add it again.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the shell script to nix store
2. Install mathematica
3. Wait?
4. Have to add the shell script again.
5. Rebuild your NixOS or Home Manager config

### Expected behavior
Not having to repeatedly add the shell script to the nix store.

### Additional context
```
error: builder for '/nix/store/pi5d4a2kr7f0lmbkdaz18cgbaxs9nflb-Mathematica_13.1.0_BNDL_LINUX.sh.drv' failed with exit code 1;
       last 8 log lines:
       >
       > ***
       > This nix expression requires that Mathematica_13.1.0_BNDL_LINUX.sh is
       > already part of the store. Find the file on your Mathematica CD
       > and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/pi5d4a2kr7f0lmbkdaz18cgbaxs9nflb-Mathematica_13.1.0_BNDL_LINUX.sh.drv'.

```
### Notify maintainers

@herberteuler

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
result.
```console
[annaaurora@LenOwO:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.11 (Raccoon), 22.11.20220918.f677051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192886
