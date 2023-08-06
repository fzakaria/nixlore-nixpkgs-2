From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris: Unable to find the shared mono path
Date: Sun, 06 Aug 2023 21:43:36 +0000
Message-ID: <247586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247586
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When creating a new wine prefix with Lutris, the shared mono path is not found and a dialogue will appear asking if the user wants to download it. I'm already using the `*Full` package which has the `embedInstallers` flag on, so the installer should already be present in `$out/share/wine/mono`. I checked my `/nix/store` and it *is* present as expected, but wine is unable to detect it for some reason.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Lutris and wine e.g. `nix shell nixpkgs#{lutris,wineWowPackages.stagingFull}`
2. Create a new prefix via Lutris by installing a new game, etc.

### Expected behavior
Wine should be able to find the mono path.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/72612857/bfda1170-d430-4a24-a487-dfd57a6ad16b)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Madouura

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.20230726.f3fbbc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/7gfqnq3bgpyfl8xv80r3wbzqkyv4bwc1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247586
