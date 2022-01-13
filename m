From: "Jonasmadsen" <Jonasmadsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: django_extensions fails to build on nixos unstable, worked a few days ago.
Date: Thu, 13 Jan 2022 23:08:00 +0000
Message-ID: <154950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154950
X-GitHub-Login: Jonasmadsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
python38Packages.django_extensions and python39Packages.django_extensions
Fails to build. I discovered it as it was a dependency of Archivebox that also doesnt build now.

### Steps To Reproduce
Simple way to reproduce is:
1. create a ``` config.nix``` file
2. Paste:
```console
`{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    python38Packages.django_extensions
  ];
  system.stateVersion = "21.11";
}
```
3. run 
```console
nixos-rebuild build-vm -I nixos-config=./config.nix
```


### Expected behavior
I expected the package to build and not fail with errors.
It appears it is the test's that fail and not the actual build.

### Screenshots
![image](https://user-images.githubusercontent.com/36917429/149422088-40e5cd4f-2d0d-4cb0-b2ea-e3bc524fd6d5.png)

### Additional context
I have much larger configuration.nix file that I choose not to include as it is the same error i got in the minimal version and all the other clutter likely is not responsible.

### Notify maintainers
No maintainers for either of the packages :(

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre345234.b2737d4980a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154950
