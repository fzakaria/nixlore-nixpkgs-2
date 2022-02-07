From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire Update Broke EasyEffects
Date: Mon, 07 Feb 2022 14:29:41 +0000
Message-ID: <158476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158476
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After the recent update to Pipewire ( two commits on master branch: 3beb2a3aff32a380ca9b511270e4044ae283bf08 40af850b99185933bca50ad533bbfbdbf4118c1b ) EasyEffects always crashes when any sound playback is attempted.

### Steps To Reproduce
1. Use Pipewire
2. Install EasyEffects and maybe add an effect ( I did not think to test an empty chain ).

### Expected behavior
Playback of appropriately filtered sound.

### Additional context
I use bs2b and equalizer. After I reverted the two commits in my fork of nixpkgs, the program works properly.

### Notify maintainers
@jansol @jtojnar @Kranzes 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/nlmr383l7l3lbhmy6gm5rc7z1ldy2l3n-nix-info
copying path '/nix/store/nlmr383l7l3lbhmy6gm5rc7z1ldy2l3n-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-22.05pre347947.689b76bcf36"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158476
