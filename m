From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rotary encoder from keyboard is broken on master
Date: Thu, 10 Feb 2022 20:37:40 +0000
Message-ID: <159033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159033
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My Keychron Q2 keyboard has a volume knob, which does not seem to work on master. On the `release-21.11` branch everything works as expected. I'm not entirely sure how to bisect this, so I thought I'd open up an issue to see if anyone else has an idea.

I do use QMK to configure some mappings, but this happens on the stock firmware as well.

On `release-21.11`, it sends `XF86AudioMute` when pressing the knob, and `XF86AudioRaiseVolume`/`XF86AudioLowerVolume` when rotating it. On master, rotating/pressing it does not do anything. I suspect this is an issue with the rotary encoder drivers somewhere, but I know very little about the subject.

I have tried downgrading the kernel, but that did not fix anything. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Buy a Keychron Q2
2. Notice the knob not working when using NixOS master

### Expected behavior
Rotating/pressing the knob should change the system volume. 

### Additional context
See https://github.com/qmk/qmk_firmware/issues/16097 as well, it may have some relevant information.

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(ivv): `"home-manager, nixpkgs"`
 - channels(root): `"nixos-22.05pre345234.b2737d4980a"`
 - nixpkgs: `/home/ivv/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159033
