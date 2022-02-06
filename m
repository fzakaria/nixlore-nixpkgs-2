From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dot in attribute names in services.ipfs.extraConfig
Date: Sun, 06 Feb 2022 00:28:19 +0000
Message-ID: <158308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158308
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Options in `services.ipfs.extraConfig` whose name contains a dot are incorrectly set by the pre-start-script because the ipfs executable cannot differentiate between dots delimiting the attribute path and dots within an attribute name.

### Steps To Reproduce
 1. ```nix
    {
      services.ipfs = {
        enable = true;
        extraConfig.Gateway.PublicGateways."example.test" = {
          UseSubdomains = true;
          Paths = [ "/ipfs" "/ipns" ];
        };
      };
    }
    ```
 2. ```sh
    cat /var/lib/ipfs/config
    ```
### Expected behavior
Dots within attribute names should be escaped or however ipfs requires to properly set the config options.

### Additional context
<https://github.com/NixOS/nixpkgs/blob/f6ddd55d5f9d5eca08df138c248008c1ba73ecec/nixos/modules/services/network-filesystems/ipfs.nix#L260-L274>

Seems to be a problem in ipfs: <https://github.com/ipfs/go-ipfs/blob/ef866a1400b3b2861e5e8b6cc9edc8633b890a0a/repo/common/common.go#L30-L56>

### Notify maintainers
@fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335288.3ddd960a3b5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158308
