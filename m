From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `error: cannot coerce a set to a string` when using `makePythonPath` on packages from the `unstable` or `master` channels
Date: Thu, 02 Feb 2023 21:39:04 +0000
Message-ID: <214264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214264
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As in the title; when using `makePythonPath` on packages from the `unstable` or `master` channel, I get `error: cannot coerce a set to a string`; this does not happen with packages from previous channels, such as the latest stable `22.11`. `env` is a set at [line 295 of cpython's `default.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/interpreters/python/cpython/default.nix#L295) on the `unstable` and `master` channels, while it [doesn't exist](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/development/interpreters/python/cpython/default.nix#L295) in the same file on `22.11`.

```
error: cannot coerce a set to a string

       at /nix/store/dxfmn2pdvvpiark08jlwc8s8gkhviiw1-source/pkgs/development/interpreters/python/cpython/default.nix:295:3:

          294|
          295|   env = {
             |   ^
          296|     CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);

       … while evaluating the attribute 'env' of the derivation 'python3-3.11.1'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating 'hasPythonModule'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:47:21:

           46|   # Check whether a derivation provides a Python module.
           47|   hasPythonModule = drv: drv?pythonModule && drv.pythonModule == python;
             |                     ^
           48|

       … from call site

       … while evaluating 'requiredPythonModules'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:50:27:

           49|   # Get list of required Python modules given a list of derivations.
           50|   requiredPythonModules = drvs: let
             |                           ^
           51|     modules = lib.filter hasPythonModule drvs;

       … from call site

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:67:33:

           66|         pythonPath = [ ]; # Deprecated, for compatibility.
           67|         requiredPythonModules = requiredPythonModules drv.propagatedBuildInputs;
             |                                 ^
           68|       };

       … while evaluating 'requiredPythonModules'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:50:27:

           49|   # Get list of required Python modules given a list of derivations.
           50|   requiredPythonModules = drvs: let
             |                           ^
           51|     modules = lib.filter hasPythonModule drvs;

       … from call site

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:67:33:

           66|         pythonPath = [ ]; # Deprecated, for compatibility.
           67|         requiredPythonModules = requiredPythonModules drv.propagatedBuildInputs;
             |                                 ^
           68|       };

       … while evaluating 'requiredPythonModules'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:50:27:

           49|   # Get list of required Python modules given a list of derivations.
           50|   requiredPythonModules = drvs: let
             |                           ^
           51|     modules = lib.filter hasPythonModule drvs;

       … from call site

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:56:66:

           55|   # providing Python modules.
           56|   makePythonPath = drvs: lib.makeSearchPath python.sitePackages (requiredPythonModules drvs);
             |                                                                  ^
           57|

       … while evaluating 'makeSearchPath'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/lib/strings.nix:145:5:

          144|     # List of base paths
          145|     paths:
             |     ^
          146|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));

       … from call site

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:56:26:

           55|   # providing Python modules.
           56|   makePythonPath = drvs: lib.makeSearchPath python.sitePackages (requiredPythonModules drvs);
             |                          ^
           57|

       … while evaluating 'makePythonPath'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/development/interpreters/python/python-packages-base.nix:56:20:

           55|   # providing Python modules.
           56|   makePythonPath = drvs: lib.makeSearchPath python.sitePackages (requiredPythonModules drvs);
             |                    ^
           57|

       … from call site

       at /nix/store/xk0i1l6d20rgdvfkfdsvwn7wr6j7b64h-source/lib.nix:626:15:

          625|             "--prefix PYTHONPATH : ${
          626|               ppkgs.makePythonPath propagatedBuildInputs
             |               ^
          627|             }"

       … while evaluating 'flatten'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/lib/lists.nix:138:13:

          137|   */
          138|   flatten = x:
             |             ^
          139|     if isList x

       … from call site

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/lib/lists.nix:140:24:

          139|     if isList x
          140|     then concatMap (y: flatten y) x
             |                        ^
          141|     else [x];

       … while evaluating anonymous lambda

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/lib/lists.nix:140:21:

          139|     if isList x
          140|     then concatMap (y: flatten y) x
             |                     ^
          141|     else [x];

       … from call site

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/lib/lists.nix:140:10:

          139|     if isList x
          140|     then concatMap (y: flatten y) x
             |          ^
          141|     else [x];

       … while evaluating 'flatten'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/lib/lists.nix:138:13:

          137|   */
          138|   flatten = x:
             |             ^
          139|     if isList x

       … from call site

       at /nix/store/xk0i1l6d20rgdvfkfdsvwn7wr6j7b64h-source/lib.nix:622:29:

          621|             outputs;
          622|           makeWrapperArgs = flatten [
             |                             ^
          623|

       … while evaluating anonymous lambda

       at /nix/store/xk0i1l6d20rgdvfkfdsvwn7wr6j7b64h-source/lib.nix:533:24:

          532|       let a-names = attrNames a;
          533|       in (mapAttrs (n: v:
             |                        ^
          534|         if (isAttrs v) then

       … from call site

       … while evaluating the attribute 'makeWrapperArgs' of the derivation 'valiant-1.0.0.0'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'outPath'

       at /nix/store/9qaip1bfz0wjb8503a3vw66fqnqmgwai-source/lib/customisation.nix:214:7:

          213|       drvPath = assert condition; drv.drvPath;
          214|       outPath = assert condition; drv.outPath;
             |       ^
          215|     };
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `makePythonPath` on `propagatedBuildInputs` or `propagatedNativeBuildInputs` from the unstable or master channel.

### Expected behavior
I expected `makePythonPath` to work as on previous channels, by excluding the `env` set, filtering out attribute sets, etc.

### Additional context
Note that, while my channel is custom, I'm actually using a flake with the `nixos-22.11` and `unstable` channels; the former is pinned, while the latter is not.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(shadowrylander): `"j"`
 - channels(root): `"j, nixos-21.11.336282.ed02c2ba038"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214264
