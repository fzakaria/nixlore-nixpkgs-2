From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Tue, 23 Feb 2021 15:33:22 +0000
Message-ID: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

An anonymous NixOS module (not included in `imports` by path but as a function/attr set) cannot be disabled, both because on import the module key is not specific to a module but to an import and because `filterModules` tries to convert all non-string elements of `disabledModules` to strings, probably expecting them to be paths.

This defeats the standardized `nixosModules` api of flakes, since one must rely on the file structure for importing *and* disabling for `disabledModules` to work.

**To Reproduce**

1. add `disabledModules = [ {} ];` to `configuration.nix`
2. try to `nixos-rebuild build`
3. Result:
~~~
[root@longitude-j:/etc/nixos]# nixos-rebuild build
building Nix...
error: --- TypeError ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-instantiate
at: (200:81) in file: /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix

   199|         let
   200|           moduleKey = m: if isString m then toString modulesPath + "/" + m else toString m;
      |                                                                                 ^
   201|           disabledKeys = map moduleKey disabled;

cannot coerce a set to a string
~~~

**Expected behavior**

If possible, modules should probably get a unique key, regardless of how they are given. This should also be used in `disabledModules`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114131
