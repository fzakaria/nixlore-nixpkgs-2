From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi-rbw has missing runtime dependencies on nixOS 22.11
Date: Sat, 25 Feb 2023 19:32:53 +0000
Message-ID: <218311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218311
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the nixos-22.11 repo, the package rofi-rbw doesn't run when installed alone.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Include ``pkgs.rofi-rbw`` in your ``environment.systemPackages``
2. ```nixos-rebuild switch```
3. Try to run ```rofi-rbw```
### Expected behavior
The command would run normally, prompting you to enter your baseurl, username and password.

### Screenshots
![image](https://user-images.githubusercontent.com/4696350/221375815-6b64844f-5939-4d61-b1bf-e866fa33d823.png)
See https://github.com/fdw/rofimoji/issues/106

If you'd happen to additionally install just ``wtype`` then this would happen:
![image](https://user-images.githubusercontent.com/4696350/221375851-88c6c525-e9e9-4818-824a-3e9487c991cb.png)

And finally if ``pkgs.rbw`` is available, it would work just fine:
![image](https://user-images.githubusercontent.com/4696350/221375894-8d580cb4-2184-4213-a500-79a79c0d0679.png)

### Additional context
Suggested fix:
- Add the following to ``buildInputs``:
```
   buildInputs = [
      rbw
      wtype
   ];
```
### Notify maintainers

@dit7ya

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nikp123@HP-Box /e/n/s/default> nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry 'https://nixos.org/channels/nixos-22.11/nixexpr.tar.xz' cannot be downloaded, ignoring
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info
copying path '/nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info' from 'https://cache.nixos.org'...
warning: Nix search path entry 'https://nixos.org/channels/nixos-22.11/nixexpr.tar.xz' cannot be downloaded, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.20230223.50c23cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable, nixpkgs-22.11"`
warning: Nix search path entry 'https://nixos.org/channels/nixos-22.11/nixexpr.tar.xz' cannot be downloaded, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218311
