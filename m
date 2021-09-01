From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify cannot start in Wayland mode
Date: Wed, 01 Sep 2021 09:20:33 +0000
Message-ID: <136362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136362
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When starting Spotify using the Ozone platform, on Wayland mode, it crashes to a segmentation fault.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start spotify on a Sway (or other Wayland) session with: `spotify --enable-features=UseOzonePlatform --ozone-platform=wayland`
2. Witness a SIGSEGV:

```
/nix/store/g6ckv8vqb8zh395zaapr19dsdilvd37m-spotify-1.1.55.498.gf9a83c60/bin/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/g6ckv8vqb8zh395zaapr19dsdilvd37m-spotify-1.1.55.498.gf9a83c60/bin/.spotify-wrapped)
/nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped)
/nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/p6b9qzkp4inda1cqihsh7jpw5ybjlngl-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
fish: Job 1, 'spotify --enable-features=UseOz…' terminated by signal SIGSEGV (Address boundary error)
```

### Expected behavior

Spotify should start normally.

### Notify maintainers

@eelco @ftrvxmtrx @sheenobu @mudri @timokau @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.13, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre299299.3a8d7958a61"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136362
