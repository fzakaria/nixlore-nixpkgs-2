From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `gnu = true;` fails due to `services.xserver.startGnuPGAgent` no longer being an option.
Date: Tue, 03 Oct 2023 23:43:31 +0000
Message-ID: <258877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258877
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I set `gnu = true;` in `configuration.nix`, the rebuild fails as `services.xserver.startGnuPGAgent` is no longer a valid option.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `gnu = true;`
2. `sudo nixos-rebuild switch`
3. Error thrown:
> Failed assertions:
       - The option definition `services.xserver.startGnuPGAgent' in `/nix/store/bfg7xzgvbhxhs7vnl7lynaxmjhmvc4j0-nixos/nixos/nixos/modules/config/gnu.nix' no longer has any effect; please remove it.
       See the 16.09 release notes for more information.

### Expected behavior
`gnu = true;` should not fail.

### Screenshots
\-

### Additional context
\-

### Notify maintainers
@ajs124 
@pennae 
@prusnak 
@Ericson2314 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11pre530560.f5892ddac112`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(ashvith): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258877
