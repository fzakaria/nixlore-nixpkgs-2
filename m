From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Geth service: extraArgs is broken
Date: Mon, 16 May 2022 07:44:33 +0000
Message-ID: <173236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173236
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Specifying extraArgs for the geth service does not work since 
[escapeShellArgs](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/nixos/modules/services/blockchain/ethereum/geth.nix#L172) adds single quotes to arguments which for some reason geth cannot handle.
### Steps To Reproduce
This service definition will not work
```
  services.geth.eth = {
    enable = true;
    extraArgs = [
        "--v5disc"
         "--light.serve 50"
      ];
  };
```
### Expected behavior
The above definition should work

### Notify maintainers
@ncfavier @bachp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173236
