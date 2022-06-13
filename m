From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscaled: running out of file descriptors on NixOS
Date: Mon, 13 Jun 2022 12:14:09 +0000
Message-ID: <177511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177511
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`tailscaled` runs out of file descriptors on NixOS

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.tailscale` and use its DNS
2. wait
3. massive packet loss
4. logs show "too many open files"

### Expected behavior
It to not do that

### Screenshots
https://gist.github.com/Sciencentistguy/06c72ff062de88f07f2b0e13e8e341c7

### Additional context
https://github.com/Sciencentistguy/nixfiles/tree/a3c706bbfc0d775bccf15716f37062e8c385e811

### Notify maintainers
@danderson 
@martinbaillie 
@twitchyliquid64 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11.20220610.7b3e907`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177511
