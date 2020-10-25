From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild build --flake` and `nixos-rebuild build --flake .` produce different results
Date: Sun, 25 Oct 2020 04:51:29 +0000
Message-ID: <101648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101648
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

**Steps To Reproduce**

```
❯ nixos-rebuild build --flake
❯ echo $?
1
# no idea what happened, but it wasn't good
```

```
❯ nixos-rebuild build --flake .                               
building the system configuration...
error: --- Error --------------------------------------------------------------------------------------------------------- nix
flake 'git+file:///home/cole/code/nixos-flake-example?ref=master&rev=72f39dbc313b395437e892f722d270a50e9c995b' does not provide attribute 'packages.x86_64-linux.nixosConfigurations."slynux".config.system.build.toplevel', 'legacyPackages.x86_64-linux.nixosConfigurations."slynux".config.system.build.toplevel' or 'nixosConfigurations."slynux".config.system.build.toplevel'
```

**Expected behavior**

I expected them to do the same thing, or the former to throw an error.

`nix (Nix) 3.0pre20200829_f156513`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101648
