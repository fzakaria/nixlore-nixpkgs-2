From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is there a neat way of using gitIgnoreSource with haskellPackages.developPackage
Date: Sat, 07 Nov 2020 08:17:20 +0000
Message-ID: <103062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103062
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment this seems to be the neatest way:

```nix
haskellPackages.developPackage rec {
  root = ./.;
  modifier = drv:
    pkgs.haskell.lib.overrideSrc drv {
      src = (pkgs.nix-gitignore.gitignoreSource [ ] root);
    };
}
```

Sadly this doesn't work:

```
haskellPackages.developPackage rec {
  root = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103062
