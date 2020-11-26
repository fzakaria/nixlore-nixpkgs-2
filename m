From: "darkleaf" <darkleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [ruby] bundlerEnv does not respect propagatedBuildInputs
Date: Thu, 26 Nov 2020 21:08:44 +0000
Message-ID: <105079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105079
X-GitHub-Login: darkleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

bundlerEnv does not respect propagatedBuildInputs.

[gem-config/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix#L306-L308) defines `propagatedBuildInputs` for the execjs gem:

```
  execjs = attrs: {
    propagatedBuildInputs = [ v8 ];
  };
```

I expect that when I install my gems then my PATH will contain the `d8` binary from the `v8` package.  

**To Reproduce**

1. clone https://github.com/darkleaf/nix-gem-propagated-build-inputs-bug
2. `nix-shell --pure -v`
3. type d8 and press enter
4. `bash: d8: command not found`

**Expected behavior**

`d8` will run the REPL session

You can uncomment `pkgs.v8` in the `shell.nix` file.

**Notify maintainers**

@manveru

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(mikhail): `"nixpkgs-21.03pre249162.1dc37370c48"`
 - nixpkgs: `/Users/mikhail/.nix-defexpr/channels/nixpkgs`

It also reproduces on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105079
