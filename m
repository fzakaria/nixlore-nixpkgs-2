From: "timsofteng" <timsofteng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cypress failed on test opening
Date: Fri, 03 Sep 2021 08:08:39 +0000
Message-ID: <136555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136555
X-GitHub-Login: timsofteng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cypress failed due to lack of permissions when you open any of js test file.

Here is trace:
`Error: EACCES: permission denied, open '/home/tim/.config/Cypress/cy/production/browsers/chromium-stable/interactive/CypressExtension/background.js'`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Cypress from unstable.
2. Invoke `Cypress` from terminal.
3. Launch any js test file.

### Expected behavior
I guess it is bug with permissions. Should work:)

### Screenshots
![image](https://user-images.githubusercontent.com/51912173/131972260-c51897d8-bac0-41bf-995e-dd717a6a08fc.png)


### Additional context
Tried to make recursive chmod for whole .config/Cypress dir but looks like Cypress rewrite it config itself everytime.

### Notify maintainers
@tw-360vier 
@mmahut 


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info
copying path '/nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.05pre289039.d1601a40c48"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136555
