From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing-init.service: error while merging configuration due to api key reset
Date: Tue, 10 Oct 2023 16:50:05 +0000
Message-ID: <260262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260262
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you add enough (minimum number I haven't searched for) settings, then the script of applying these settings via api will not be able to execute completely and curl will generate "CSRF Error" error, this happens because syncthing resets api key after applying a certain number of settings

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable services.syncthing
2. Add several devices and options
3. Check logs of syncthing-init.service, there will be errors

### Expected behavior
syncthing-init.service will execute entirely with no errors and will apply the entire configuration without errors

### Screenshots
![errors in log](https://0x0.st/s/Mz_Wdez1efj5w3vyDkkDJQ/H4Zc.png)

### Additional context
I made a vm with the minimal configuration at which the error is reproduced
I used nixpkgs commit fdd898f8f79e8d2f99ed2ab6b3751811ef683242
Config for vm - https://0x0.st/s/ig6jujMXOGtBTFExhhW6nw/H4HC.nix
Steps to reproduce

1. Download nixpkgs - `curl -LO https://github.com/NixOS/nixpkgs/archive/fdd898f8f79e8d2f99ed2ab6b3751811ef683242.tar.gz`
2. Unpack - `tar -xf fdd898f8f79e8d2f99ed2ab6b3751811ef683242.tar.gz`
3. Download vm config - `curl -LO https://0x0.st/s/ig6jujMXOGtBTFExhhW6nw/H4HC.nix`
4. Build vm - `nixos-rebuild -I "nixpkgs=nixpkgs-fdd898f8f79e8d2f99ed2ab6b3751811ef683242" -I nixos-config=./H4HC.nix build-vm --no-flake`
5. Run vm, login as `test` with password `test`
6. Run `sudo systemctl status syncthing-init.service`
7. Get "CSRF Error" and parse error from jq

Also during testing I managed to fix this by parsing the api key before each curl call, this helps but looks like a dirty solution

### Notify maintainers

@doronbehar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260262
