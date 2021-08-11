From: "Donaim" <Donaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `streamlink-twitch-gui-bin`: missing runtime dependencies
Date: Wed, 11 Aug 2021 11:01:42 +0000
Message-ID: <133488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133488
X-GitHub-Login: Donaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot view any content when running the `strealink-twitch-gui-bin` program because it complains about missing binaries.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix-shell -I nixpkgs=/nix/var/nix/profiles/per-user/$USER/channels/nixos-unstable -p streamlink-twitch-gui-bin`
2. run `streamlink-twitch-gui`
3. try to watch any stream

### Expected behavior
No errors, stream works

### Notify maintainers
@rileyinman 

### Metadata
`[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.3670.310885ec804 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(admin): `"nixos-unstable-21.11pre304626.8ecc61c91a5, nixpkgs-20.09.4393.068984c00e0"`
 - nixpkgs: `/home/$USER/.nix-defexpr/channels/nixpkgs`

### Possible fix

Add `VLC` and `streamlink` as runtime dependencies because the following works for me:
`nix-shell -I nixpkgs=/nix/var/nix/profiles/per-user/$USER/channels/nixos-unstable -p streamlink-twitch-gui-bin streamlink vlc`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133488
