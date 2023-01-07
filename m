From: "SharkLava" <SharkLava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris doesn't use Nvidia GPU in dual graphics laptop
Date: Sat, 07 Jan 2023 03:12:45 +0000
Message-ID: <209408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209408
X-GitHub-Login: SharkLava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lutris does not use the discrete GPU on my laptop even if I run it with `nvidia-offload`, it instead uses my integrated AMD graphics. Adding `nvidia-offload` to the Command Prefix in the game configuration doesn't help either.

### Steps To Reproduce
1. Install lutris
2. Run it from the terminal using `nvidia-offload lutris`
3. Run a game

### Expected behavior
`nvidia-smi` should show GPU usage by the game however that is not the case.

### Additional context
`nvidia-offload` seems to work with other applications but it doesn't behave as expected with lutris or any games launched from it.
I should also mention that I am quite new to the Nix ecosystem so I might be missing something very obvious.
### Notify maintainers
@Madouura 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 22.11 (Raccoon), 22.11.1421.e9ade2c8240`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(shark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209408
