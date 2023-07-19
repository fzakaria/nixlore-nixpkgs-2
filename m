From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Wed, 19 Jul 2023 11:44:19 +0000
Message-ID: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(and I'm feeling fine).

I bisected across 16k commits of nixpkgs on a nix store on an nfs drive, where evaluating the sample flake I had at hand took 3+ minutes. Please clap.

This is the flake I used as an example:

```
{
  inputs = {
    nixpkgs.url = "/home/rski/garage/Code/nixpkgs";
  };

  outputs = { nixpkgs, ... }:
    let pkgs = import nixpkgs { system = "x86_64-linux"; };
    in {
      packages = {
        gopls = (pkgs.buildGo120Module {
          pname = "gopls";
          version = "unstable";
          src = pkgs.buildPackages.fetchFromGitHub {
            owner = "golang";
            repo = "tools";
            rev = "gopls/v0.12.2";
            sha256 = "sha256-mbJ9CzJxhAxYByfNpNux/zOWBGaiH4fvIRIh+BMprMk=";
          };
          vendorSha256 = "sha256-Wx0tXrw3Y3Of3aZNYiD9EVYKFpqA3kqe5tFqppoe0A0=";
          modRoot = "gopls";
          doCheck = false;
          check = false;
          subPackages = [ "." ];
        });
      };
    };
}
```
and with the command  `rm -f flake.lock && nix build .#packages.gopls` (there's probably a better way to update flake.lock to reflect git checkouts in the local nixpkgs repo, but see the part about every nix eval taking 3+ minutes)

At commit 09720cc41f0, the build fails, at `git checkout 09720cc41f0~1`, commit a6c64b2c29b things work again.

I'm _guessing_ the problem is https://github.com/NixOS/nixpkgs/pull/235556/commits/1a29857b8a93f5259f0c2e919becc0bf9db24f85, but I have not tried it yet.


### Steps To Reproduce
Steps to reproduce the behavior:
1. have /nix on an nfs drive
2. have any derivation try to build, see sample flake above
3. failure!

Output logs of the failure ( nix log /nix/store/bvx11f2mbwhn86czn220520qwc3i52ps-gopls-unstable.drv)
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/lpmhj0fh1ww4zby35m4lfvnq0sm60jfd-source
cp: preserving permissions for 'source/.gitignore': Operation not supported
cp: preserving permissions for 'source/README.md': Operation not supported
cp: preserving permissions for 'source/go.mod': Operation not supported
cp: preserving permissions for 'source/txtar/archive_test.go': Operation not supported
cp: preserving permissions for 'source/txtar/archive.go': Operation not supported
cp: preserving permissions for 'source/txtar': Operation not supported
cp: preserving permissions for 'source/PATENTS': Operation not supported
cp: preserving permissions for 'source/cmd/ssadump/main.go': Operation not supported
cp: preserving permissions for 'source/cmd/ssadump': Operation not supported
cp: preserving permissions for 'source/cmd/go-contrib-init/contrib.go': Operation not supported
cp: preserving permissions for 'source/cmd/go-contrib-init/contrib_test.go': Operation not supported
cp: preserving permissions for 'source/cmd/go-contrib-init': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph/main.go': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph/testdata/src/pkg/pkg_test.go': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph/testdata/src/pkg/pkg.go': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph/testdata/src/pkg': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph/testdata/src': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph/testdata': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph/main_test.go': Operation not supported
cp: preserving permissions for 'source/cmd/callgraph': Operation not supported
cp: preserving permissions for 'source/cmd/goimports/doc.go': Operation not supported
cp: preserving permissions for 'source/cmd/goimports/goimports_not_gc.go': Operation not supported
cp: preserving permissions for 'source/cmd/goimports/goimports_gc.go': Operation not supported
cp: preserving permissions for 'source/cmd/goimports/goimports.go': Operation not supported
cp: preserving permissions for 'source/cmd/goimports': Operation not supported
cp: preserving permissions for 'source/cmd/gotype/gotype.go': Operation not supported
[snip]
do not know how to unpack source archive /nix/store/lpmhj0fh1ww4zby35m4lfvnq0sm60jfd-source
```

At some point, I was also seeing 
```
      > Cannot copy /nix/store/49v7a7ali88cgdkfn1l9i1shz0a9lmxf-source to source: destination already exists!
       > Did you specify two "srcs" with the same "name"?
       > do not know how to unpack source archive /nix/store/49v7a7ali88cgdkfn1l9i1shz0a9lmxf-source
```
but not at the point of bisection I guess.

I have the exact same config on a NixOS laptop and an ubuntu laptop, where the store is on a not terrible partition, and it works fine there.

Some other things I tried:

- wiped /nix clean.
- added `use-sqlite-wal = false` to my nix.conf before recreating /nix
- toggled sandbox to false

I'm a bit focused on the NFS part, because I had trouble with nix on NFS in the past as well, and to me that's the big differentiator here. 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62-32152435.AroraKernel510.el7.x86_64, CentOS Linux, 7 (Core), nobuild` (arista specific OS, dw about it. Basically CentOS)
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(rski): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/rski/.nix-defexpr/channels/nixpkgs`
```
I also had nix2.11 installed, and that had the same problems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244331
