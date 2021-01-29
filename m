From: "gurjeet" <gurjeet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `mktemp -p x -t yX` broken
Date: Fri, 29 Jan 2021 01:46:39 +0000
Message-ID: <111091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111091
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**

The combination of `-p` and `-t` flags of `mktemp` lead to buggy behavior. 

**To Reproduce**

Steps to reproduce the behavior:

Install coreutils, if not already installed, and run the command with these options. I'm using Nixpkgs on Darwin, fwiw.

Use the optional `--dry-run` to prevent the command from cluttering your machine.

    nix-env -i coreutils
    mktemp --dry-run -p /tmp -t delXXX

**Current Output**

    /var/folders/n0/vljlpr0121j4bh5cd0hwqyy00000gn/T/del5BZ

**Expected Output**

    /tmp/delBJQ

**Notify maintainers**

@eelco (since they're listed as maintainer in tools/misc/coreutils/default.nix)
@rtburns-jpl (since rtburns@protonmail.com is the latest committer)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(gurjeetsingh): `"nixpkgs-20.09pre237807.0dc87c6e54f, nixos-18.09-18.09.2327.37694c8cc0e"`
 - nixpkgs: `/Users/gurjeetsingh/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111091
