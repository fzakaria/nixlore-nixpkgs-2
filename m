From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: An overlay with a `modules` attribute breaks the `openresty` package
Date: Sun, 06 Feb 2022 05:19:12 +0000
Message-ID: <158324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158324
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `openresty` package breaks if an overlay has an attribute named 'modules'.

### Steps To Reproduce

```
nix-build --expr '(import /path/to/nixpkgs/repo { overlays = [ (_: _: {modules = {};}) ]; }).openresty'
error: value is a set while a list was expected

       at .../nixpkgs/lib/trivial.nix:138:19:

          137|   */
          138|   flip = f: a: b: f b a;
             |                   ^
          139|
(use '--show-trace' to show detailed location information)
```

The above reproduction is a little contrived. In reality, I ran into this issue by having:

1. An overlay that defined `modules = { something = import ./modules/something.nix; }`
2. `services.nginx.enable = true` in my configuration.nix, which tries to build openresty

Those two things together were sufficient to trigger this issue.

### Expected behavior

openresty should not behave differently depending on whether 'modules' is defined at the top-level or not.

### Additional context

What's happening here is the following:

`nginx/generic.nix` takes an optional argument of 'modules, which it expects to be of a certain shape:

https://github.com/NixOS/nixpkgs/blob/fc84a35ac0da5cc5457e02fb2fdc316bc897d97a/pkgs/servers/http/nginx/generic.nix#L10

`openresty` uses `callPackage nginx/generic.nix` without supplying `modules`, and if `modules` has been overlayed in, `callPackage` will now set that argument:

https://github.com/NixOS/nixpkgs/blob/fc84a35ac0da5cc5457e02fb2fdc316bc897d97a/pkgs/servers/http/openresty/default.nix#L10

This issue does not impact `nginxQuic` / `nginxStable` / `nginxMainline`, even though they also use the `callPackage generic.nix` construct, because they pass in modules:

https://github.com/NixOS/nixpkgs/blob/fc84a35ac0da5cc5457e02fb2fdc316bc897d97a/pkgs/top-level/all-packages.nix#21491

It's only `openresty` which does not specify modules:

https://github.com/NixOS/nixpkgs/blob/fc84a35ac0da5cc5457e02fb2fdc316bc897d97a/pkgs/top-level/all-packages.nix#21545-21547

### Notify maintainers

I'll skip the notify for now, since I intend to make a PR myself after a little thought.

I think I've diagnosed the issue well enough that I can figure out a reasonable solution.

### Metadata

This applies to current nixpkgs master (fc84a35ac0da5cc5457e02fb2fdc316bc897d97a) on linux.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158324
