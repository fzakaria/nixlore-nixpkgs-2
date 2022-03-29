From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.wireguard...publicKey fails on newlines
Date: Tue, 29 Mar 2022 07:58:16 +0000
Message-ID: <166201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166201
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If a `networking.wireguard.interfaces.<name>.peers.<peer-index>.publicKey` contains newlines, e.g. when using `= builtins.readFile pubkey`, this bit of code
```
    let
      keyToUnitName = replaceChars
        [ "/" "-"    " "     "+"     "="      ]
        [ "-" "\\x2d" "\\x20" "\\x2b" "\\x3d" ];
      unitName = keyToUnitName publicKey;
      refreshSuffix = optionalString dynamicRefreshEnabled "-refresh";
    in
      "wireguard-${interfaceName}-peer-${unitName}${refreshSuffix}";
```
in nixos/modules/services/networking/wireguard.nix doesn't substitute the newline, and nix fails with an error like "store path contains illegal character ' '".

### Steps To Reproduce
Steps to reproduce the behavior:
1. `...publicKey = "\n"`
2. build

### Expected behavior
newline is replaced with some useful character

### Notify maintainers
@grahamc maybe

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166201
