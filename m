From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vscode`: fails to start on Mac OS
Date: Mon, 29 May 2023 17:22:57 +0000
Message-ID: <234828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234828
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Visual Studio Code 1.78.2 fails to start on Mac OS when installed through Nix:

https://github.com/NixOS/nixpkgs/assets/38578268/c91c36c7-689e-4d5f-9522-9236c7abbf53

`spctl` doesn't like it:
```
$ spctl --verbose --assess --type execute /nix/store/0pwc8488074zchjf00k28dxknszifsla-vscode-1.78.2/Applications/Visual\ Studio\ Code.app
/nix/store/0pwc8488074zchjf00k28dxknszifsla-vscode-1.78.2/Applications/Visual Studio Code.app: a sealed resource is missing or invalid
```
Tried two different machines, one aarch64 (Studio, Ventura 13.3.1a) and one x86_64 (2019 MBP, Ventura 13.3) with the same result. Downloading VSCode 1.78.2 directly from Microsoft and running that works fine so I'm inclined to assume it's some sort of issue with the Nix package.

### Steps To Reproduce
```
$ nix-shell -p vscode
[nix-shell:~]$ code
Killed: 9
```
### Notify maintainers

@eadwu, @maxeaubrey, @bobby285271

### Metadata
From the Mac Studio:
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(morgan): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/morgan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234828
