From: "zoranbosnjak" <zoranbosnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to build behind SSL proxy
Date: Fri, 11 Nov 2022 12:06:01 +0000
Message-ID: <201189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201189
X-GitHub-Login: zoranbosnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build` does not work behing SSL proxy (`nix` on `ubuntu-22.04`).

I was given a `company.crt` file which was installed to `/etc/ssl/certs`, followed by `sudo update-ca-certificates`. Internet connectivity is working correctly, for example:
```bash
curl https://nixos.org
git clone https://git.savannah.gnu.org/git/hello.git/
...
```
However, it looks like the `nix-build` can not fetch from `https`. For example:
```nix
# myhello.nix
with (import <nixpkgs> {});

stdenv.mkDerivation rec {
  name = "test";
  src = fetchgit {
    url = "https://git.savannah.gnu.org/git/hello.git";
    rev = "fab5dca74c099b1663dce30d9e11c2d83ecf3078";
    sha256 = "1p0pnwcbgf5aks0zd52k9xkkjn8pfmk475aq640cyd05f06zzlgi";
    fetchLFS = false;
    fetchSubmodules = false;
    deepClone = false;
    leaveDotGit = false;
  };

  installPhase = ''
    mkdir -p $out
    cat ${src}/README > $out/README
  '';
}
```
`nix-build myhello.nix` works as expected in the environment without SSL proxy. But in the case of a proxy, I am getting this error:
```
$ nix-build myhello.nix 
these 2 derivations will be built:
  /nix/store/9jdmvzsy5s9xz7j4cazi9rjckagr6brm-hello-fab5dca.drv
  /nix/store/466hiq5vj1ha9xms8n2nc886r9751nz1-test.drv
building '/nix/store/9jdmvzsy5s9xz7j4cazi9rjckagr6brm-hello-fab5dca.drv'...
exporting https://git.savannah.gnu.org/git/hello.git (rev fab5dca74c099b1663dce30d9e11c2d83ecf3078) into /nix/store/5x5qhmxly7vnpr5ldc0q3wz5z3f9h3q5-hello-fab5dca
Initialized empty Git repository in /nix/store/5x5qhmxly7vnpr5ldc0q3wz5z3f9h3q5-hello-fab5dca/.git/
fatal: unable to access 'https://git.savannah.gnu.org/git/hello.git/': SSL certificate problem: unable to get local issuer certificate
fatal: unable to access 'https://git.savannah.gnu.org/git/hello.git/': SSL certificate problem: unable to get local issuer certificate
fatal: unable to access 'https://git.savannah.gnu.org/git/hello.git/': SSL certificate problem: unable to get local issuer certificate
Unable to checkout fab5dca74c099b1663dce30d9e11c2d83ecf3078 from https://git.savannah.gnu.org/git/hello.git.
error: builder for '/nix/store/9jdmvzsy5s9xz7j4cazi9rjckagr6brm-hello-fab5dca.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/466hiq5vj1ha9xms8n2nc886r9751nz1-test.drv' failed to build
```
The certificates are fine with `git clone` from the shell:
```
$ git clone https://git.savannah.gnu.org/git/hello.git/
Cloning into 'hello'...
remote: Counting objects: 4610, done.
remote: Compressing objects: 100% (1147/1147), done.
remote: Total 4610 (delta 3431), reused 4610 (delta 3431)
Receiving objects: 100% (4610/4610), 7.63 MiB | 6.82 MiB/s, done.
Resolving deltas: 100% (3431/3431), done.
```
**Steps To Reproduce**

1. Need to be behind SSL proxy.
2. Install `ubuntu-22.04`, adjust certificates for internet access.
3. Install `nix`, following <https://nixos.org/manual/nix/unstable/installation/env-variables.html#nix_ssl_cert_file>
5. Create simple `myhello.nix` which is fetching something from `https` (see above).
6. run `nix-build myhello.nix`

**Expected behavior**

A `result` link is expected after running `nix-build`, even if running behind proxy.

**`nix-env --version` output**
```
$ nix-env --version
nix-env (Nix) 2.11.1

$ cat /etc/lsb-release 
DISTRIB_ID=Ubuntu
DISTRIB_RELEASE=22.04
DISTRIB_CODENAME=jammy
DISTRIB_DESCRIPTION="Ubuntu 22.04.1 LTS"
```
**Additional context**

There are already a lot of issues reported on this topic, some are 6 or 7 years old, a lot of them are closed (sorry if it's a duplicate). But I was not able to find any workaround to the problem, despite trying hard with many proposed workarounds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201189
