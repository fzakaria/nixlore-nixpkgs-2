From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot set custom nixpkgs in containers when using flakes
Date: Fri, 19 May 2023 17:12:19 +0000
Message-ID: <232860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232860
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nominally it is possible to set a custom nixpkgs for a container with `containers.<name>.nixpkgs`. This is useful if you want to use modules not available in the main nixpkgs (e.g. you mainly use stable but want a container with an unstable module).

However, attempting to build with latest `nixos-unstable-small` will fail because the `system` variable is not passed to the container nixpkgs. This bug only appears when using flakes as there is a fallback to `builtins.currentSystem` which is available outside pure evaluation mode.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a flake.nix that includes 2 nixpkgs, e.g.
2. Define a container that sets `containers.<name>.nixpkgs` to the path of one of the inputs
3. Attempt to build

I have written a minimal example and posted it in [a gist](https://gist.github.com/artemist/7f35535f65eaca5f2d273e00536dde49)

### Expected behavior
The system should build correctly with a container using the specified nixpkgs, as it has in the past

### Screenshots
The full traceback is extremely long but the imporant part is at the beginning:
```
error: attribute 'currentSystem' missing

       at /nix/store/1slf1yzl10k0hgshp3260r0np41zf20j-source/nixos/lib/eval-config.nix:15:12:

           14|   #     of a breaking change. To set it modularly, pass `null`.
           15|   system ? builtins.currentSystem
             |            ^
           16| , # !!! is this argument needed any more? The pkgs argument can

       … while evaluating 'optional'

       at /nix/store/1slf1yzl10k0hgshp3260r0np41zf20j-source/lib/lists.nix:255:20:

          254|   */
          255|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          256|

       … from call site

       at /nix/store/1slf1yzl10k0hgshp3260r0np41zf20j-source/nixos/lib/eval-config.nix:53:8:

           52|     config = lib.mkMerge (
           53|       (optional (system != null) {
             |        ^
           54|         # Explicit `nixpkgs.system` or `nixpkgs.localSystem` should override
```
### Additional context
The bug was introduced in commit 693e2c32871dcea7fe2ef455ee77571d3a117499. I'm not quite sure why it breaks things but the commit before works and this one does not.

### Notify maintainers
The file is owned by @infinisil and the breaking commit was by @roberth

### Metadata
This happens on multiple systems but this is from my desktop where I made the minimal example.
```console
artemis@starlight ~> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.2, NixOS, 22.11 (Raccoon), 22.11.20230518.628d4bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos"`
 - channels(artemis): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232860
