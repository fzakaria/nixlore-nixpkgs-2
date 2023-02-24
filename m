From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use `runTest` if a different `specialArgs` is required per node
Date: Fri, 24 Feb 2023 11:44:54 +0000
Message-ID: <218006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218006
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `nixos-lib.runTest` doesn't allow to pass different `node.specialArgs` per node when using various `nodes`.

### Steps To Reproduce
N/A (feature request)

### Expected behavior
Since it supports using various nodes, `runTest` should also support passing different `specialArgs` per node.

### Screenshots
N/A

### Additional context
I deploy machines using terraform. Those deployments output a lock file that I use to generate `nixosConfigurations`. Each machine is different. I want to test that using `runTest`. These machines produce a k8s cluster, so they need to be tested together.

The machines get an `inventory` argument that allows them to know about themselves and about each other. [As explained in the forum](https://discourse.nixos.org/t/how-to-fix-this-infinite-recursion/25723), using `_module.args` produces an infinite recursion, so the only valid solution is to pass the inventory as `specialArgs`.

If I cannot pass a `specialArgs` per node, nodes cannot know about themselves and about each other, and thus the cluster cannot be tested with VMs as closely to production configuration as I'd want to.

This is where you can define multiple nodes for a test: https://github.com/NixOS/nixpkgs/blob/7d0ed7f2e5aea07ab22ccb338d27fbe347ed2f11/nixos/lib/testing/nodes.nix#L41-L53
This is where you can define only one single `specialArgs` shared across all nodes: https://github.com/NixOS/nixpkgs/blob/7d0ed7f2e5aea07ab22ccb338d27fbe347ed2f11/nixos/lib/testing/nodes.nix#L71-L79

To fix the problem, a possible solution would be to support the case when `node.specialArgs` is a function. In that case, the function could be called with the machine name as the 1st argument, and the `specialArgs` would be the attrset obtained from that function. Example:
```nix
{
  inventory,
  specialArgs,
  lib,
  nixos-lib,
  pkgs,
  self,
  system,
}: let
  mkHost = hostName: hostData: {config, ...}: {
    imports = with self.outputs.nixosModules; [default interactiveFlake];
  };
  getSpecialArgs = node: specialArgs.${node};
in
  nixos-lib.runTest {
    name = "k8s-cluster";
    nodes = builtins.mapAttrs mkHost inventory;
    node.specialArgs = getSpecialArgs; # This is the important part: it's a function
    hostPkgs = pkgs;

    testScript = ''
      assert False, "failing works"
    '';
  }
```
### Notify maintainers

@roberth

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10-200.fc37.x86_64, Fedora Linux, 37.20230214.0 (Silverblue), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(yajo): `"nixpkgs"`
 - nixpkgs: `/var/home/yajo/.nix-defexpr/channels/nixpkgs`
```
@moduon MT-1075

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218006
