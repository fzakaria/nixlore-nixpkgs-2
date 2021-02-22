From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmakeFlags cannot parse spaces
Date: Mon, 22 Feb 2021 22:54:14 +0000
Message-ID: <114044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114044
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `cmakeFlags` array cannot parse spaces correctly, and thinks any argument after a space is a another CMake flag. I think it splits the flag on spaces upon parsing it. The flags do get printed out correctly, however they are not handled the same way.

I've tried using all kinds of different quotes, and escaping almost every single character, but nothing seemed to work.

**To Reproduce**
Steps to reproduce the behavior:
1. Append an space to a CMake flag. (`cmakeFlags = [ "-DFoo=\"foo bar\"" ];`)
2. Watch the [`cmakeConfigurePhase`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L15) fail, as it thinks `bar` is an seperate flag, and it cannot find this local file. 
`CMake Error: The source directory "/build/source/build/bar"" does not exist.`

**Expected behavior**
`cmakeFlags` should be correctly passed to CMake, and the build should succeed.

**Additional context**
Note that when manually setting `cmakeFlagsArray`, this does work.
```nix
  preConfigure = ''
    cmakeFlagsArray=(
      $cmakeFlagsArray
      "-DFoo=\"foo bar\""
    )
  '';
```
When applying this flag from a nix-shell, it also succesfully parses it.

**Notify maintainers**
@ttuegel @lnl7

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0, NixOS, 21.05pre271444.9816b99e71c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre271444.9816b99e71c"`
 - channels(ivv): `"home-manager, nixpkgs-21.05pre271900.11cd34cd592"`
 - nixpkgs: `/home/ivv/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cmake
attribute: yuzu-{mainline,ea}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114044
