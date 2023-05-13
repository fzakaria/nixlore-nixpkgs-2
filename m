From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip appears to hang while downloading xonotic
Date: Sat, 13 May 2023 18:45:23 +0000
Message-ID: <231715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231715
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fetchzip appears to hang while downloading xonotic. It does not print any of the normal curl progress information (bytes downloaded, expected time to complete the download). This makes the installation appear to hang.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the xonotic-data package with `nix-env -iA nixpkgs.xonotic-data`
2. Wait for the download of the xonotic package to start, it will say "trying https://dl.xonotic.org/xonotic-0.8.5.zip"
3. Observe that no progress information is printed to the screen
4. (optional step) Note that a file is actually being downloaded by looking at the size of the download growing e.g. on NixOS subsequent calls of `du -sh /tmp/nix-build-xonotic-data.drv-0/file`

### Expected behavior
fetchzip would print the normal curl progress output.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/10541219/f8974026-a188-4874-a3f2-49e59a2fd87e)

### Additional context
I reproduced this on normal Linux and NixOS, with and without flakes (nix run)

### Notify maintainers

I am unsure who maintains fetchzip.

cc Xonotic maintainers @astsmtl @umazalakain

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6-76060206-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231715
