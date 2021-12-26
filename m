From: "lagunoff" <lagunoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with RDRAND on AMD Ryzen
Date: Sun, 26 Dec 2021 19:57:39 +0000
Message-ID: <152270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152270
X-GitHub-Login: lagunoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to upgrade the system from nixos-20.09 it won't start with following error:
```
terminate called after throwing an instance of 'std::runtime_error'
  what():  random_device: rdrand failed
```
Same thing if I try to install something from unstable (`https://nixos.org/channels/nixos-unstable`) . 
```console
$ nix-channel --list
nixos https://nixos.org/channels/nixos-20.09
unstable https://nixos.org/channels/nixos-unstable
$ nix-env -iA unstable.tdesktop
$ telegram-desktop
terminate called after throwing an instance of 'std::runtime_error'
  what():  random_device: rdrand failed
[1]    28708 abort (core dumped)  telegram-desktop
```
Currently running `nixos-20.09` on `AMD Ryzen 9 5950X` it seems nixos-20.09 is the last release that can work with Ryzen processors 

### Steps To Reproduce
1. Running  nixos-20.09 on AMD Ryzen try to upgrade it to  nixos-21.11
2. It won't upgrade showing this error message:
```console
building Nix...
building the system configuration...
terminate called after throwing an instance of 'std::runtime_error'
  what():  random_device: rdrand fail
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152270
