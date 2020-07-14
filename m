From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add darwin support for oneDNN
Date: Tue, 14 Jul 2020 15:42:57 +0000
Message-ID: <93127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93127
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

oneDNN is a dependency of pytorch. Today, oneDNN's `platforms` are all linux-based but oneDNN actually appears to compile fine on `x86_64-darwin`; its tests just all immediately fail because of RPATH problems.

**To Reproduce**

```
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix -L shell --impure nixpkgs#oneDNN
```

**Expected behavior**

I expect oneDNN to build and check successfully.

**Additional context**

I *think* that this problem may be able to be fixed by adding `export DYLD_LIBRARY_PATH=$PWD/src` in `preCheck` on Darwin, much like `LD_LIBRARY_PATH` is currently set and exported.

Note, for even more detail/context on CMake's support for controlling RPATH on macOS, please see https://gitlab.kitware.com/cmake/community/-/wikis/doc/cmake/RPATH-handling.

**Notify maintainers**

@alexarice @bhipple

**Metadata**

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20200714_832e111`
 - channels(mistone): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/Users/mistone/.nix-defexpr/channels/nixpkgs`
```

(Note, I am actually testing this using nix flakes, with this flake.lock:

```
$ cat flake.lock
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1594729409,
        "narHash": "sha256-/YgzhLZdSh1RMk+VzB7Wwk/ciFdifI9RpGELrZg5oNc=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "196e480ef7cf3c743dffee9c1e51e21d34ec5584",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: oneDNN
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93127
