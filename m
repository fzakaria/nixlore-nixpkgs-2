From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc: binary copied to /nix/store and to /bin
Date: Fri, 16 Apr 2021 07:51:58 +0000
Message-ID: <119597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119597
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing pandoc into a nix-shell, two copies of the pandoc binary are stored: one in /nix/store and the other in /bin, thereby using double the disk space it would normally use. This becomes a bigger problem when trying to create Docker images (via dockerTools) that contain pandoc, because the image will now be double the size than it needs to be.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell --pure -p pandoc --run "du -h /bin/pandoc"

This command will print 110M or more.

**Expected behavior**
Other nixpkgs create a symlink in /bin that points to the nix/store entry. I would expect /bin/pandoc to be a symlink, and not a copy of the binary.

**Screenshots**

The `dive` output after building an image using `pkgs.dockerTools`. Notice two pandoc entries of 165MB (in /bin and /nix/store):

![nixpkgs_pandoc_2](https://user-images.githubusercontent.com/618853/114989139-6e237580-9e97-11eb-8ed5-5f06523003ca.png)

**Additional context**

I am using pinned nixpkgs via niv when building my nix-shell and other derivations:
```
    "nixpkgs_unstable": {
        "branch": "nixpkgs-unstable",
        "description": "Nix Packages collection",
        "homepage": "",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "c0e881852006b132236cbf0301bd1939bb50867e",
        "sha256": "0fy7z7yxk5n7yslsvx5cyc6h21qwi4bhxf3awhirniszlbvaazy2",
        "type": "tarball",
        "url": "https://github.com/NixOS/nixpkgs/archive/c0e881852006b132236cbf0301bd1939bb50867e.tar.gz",
        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
    }
```
**Notify maintainers**

@peti @jtojnar @Profpatsch Can anyone confirm whether they are also seeing this and whether it is expected or not?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-31-generic, Ubuntu, 20.04 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(vagrant): `"nixpkgs-21.05pre280420.bc0144e5c9b"`
 - nixpkgs: `/home/vagrant/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
**Possibly related**

1. https://github.com/NixOS/nixpkgs/issues/94636
1. https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/development/tools/pandoc/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119597
