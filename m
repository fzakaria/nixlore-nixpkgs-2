From: "roman" <roman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gotools package no longer installing gopls
Date: Sat, 23 May 2020 21:24:37 +0000
Message-ID: <88716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88716
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `gotools` package [was relying on the fact](https://github.com/NixOS/nixpkgs/blob/1694c0b3f7ab9416f266e719001f74116878e1fa/pkgs/development/tools/gotools/default.nix#L14-L19) that there was a `cmd/gopls` directory in go's tools repo. Unfortunately, this directory was removed on commit [`8647d4c87977ec65bfce87fe963652c71cd2e0db`](https://github.com/golang/tools/commit/8647d4c87977ec65bfce87fe963652c71cd2e0db)

Not sure when the `gopls` binary stopped being shipped in nixpkgs.

**To Reproduce**
Steps to reproduce the behavior:
1. install latest version of the `gotools`
2. Search the `bin` directory of the output from the derivation and assert the `gopls` command is no longer there
3. n/a

**Expected behavior**
The gopls command should be available, it's a crucial binary, as it is used for lsp support


**Notify maintainers**
@rvolosatovs 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-51-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.1`
 - channels(roman): `"nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/home/roman/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `gotools`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88716
