From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.openssh.hostKeys permissions are too open
Date: Wed, 05 Oct 2022 15:01:10 +0000
Message-ID: <194599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194599
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`services.openssh.hostKeys` are installed with incorrect permissions
### Steps To Reproduce
Steps to reproduce the behavior:
1. Using a pre-generated key
```
services.openssh = {
    enable = true;
    hostKeys = [
        {
          bits = 4096;
          path = ./ssh_host_rsa_key; 
          type = "rsa";
        }
        {
          path = ./ssh_host_ed25519_key;
          type = "ed25519";
        }
      ];
  };

```
2. Each key copied to /nix/store with `0444` permissions (should be `0400`)

4. `sshd` does not start with "permissions are too open"
5. If I fix permissions manually, `sshd` starts correctly

### Expected behavior
`hostKeys` are copied with `0400` permissions and `sshd` starts correctly.

### Screenshots

![2022-10-05_10-57](https://user-images.githubusercontent.com/49783909/194094721-a4294fef-b199-4e98-af57-834111cc1213.png)

### Additional context
https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/services/networking/ssh/sshd.nix#L550

work-around:
```
  system.activationScripts.keysFix = ''
     ${flip concatMapStrings config.services.openssh.hostKeys (k: ''
       if [ -s "${k.path}" ]; then
          chmod 0400 "${k.path}"
       fi
     '')}
  '';

```
### Notify maintainers

### Metadata
```console
 * nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.11, NixOS, 22.11 (Raccoon), 22.11pre411917.854fdc68881`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(a): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194599
