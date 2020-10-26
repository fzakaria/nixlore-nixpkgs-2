From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: package is missing a runtime dependency on libseccomp
Date: Mon, 26 Oct 2020 04:13:37 +0000
Message-ID: <101734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101734
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The k3s package is built incorrectly, such that automatic runtime dependency misses one of its runtime dependencies. (For anyone curious, this is on me. I wrote the initial package, and it's been subtly broken since the beginning).

**To Reproduce**

The easiest way to reproduce is to boot a system that's fairly recent (nixos-unstable currently is new enough), make sure you rna `nix-collect-garbage`, and observe the following error:

```
$ nix-shell -E "(import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/718305392f0e66ac4693eaaf66e49fce8a3ae744.tar.gz") {}).pkgs.k3s"

[nix-shell:~]# k3s kubectl version
kubectl: error while loading shared libraries: libseccomp.so.2: cannot open shared object file: No such file or directory
```

Note that this error will not occur if the correct store path for that libseccomp happens to have been pulled in by another package, such as systemd. The above does reproduce when using the nixos channel version  `nixos-21.03pre248308.5d0e2dedd55`.

**Expected behavior**

The `libseccomp` dependency of k3s should be correctly captured in the usual nixpkgs runtime dependency way, and so this error shouldn't occur.

**Additional context**

So, why does this happen?

The root problem is pretty easy to understand once you spot it. One of the requirements of [automatic runtime dependencies](https://nixos.org/guides/nix-pills/automatic-runtime-dependencies.html) working is that all referenced libraries appear as plaintext strings within the output directory.

Unfortunately, k3s is packaged in a a weird way. The k3s cli is a go binary which contains a tarball containing a bunch of other binaries it runs (such as kubectl). On the first run, it unpacks that tarball into a data directory, and then runs those binaries.

nixpkgs mostly re-uses the upstream packaging scripts for building the k3s cli binary: https://github.com/NixOS/nixpkgs/blob/a948654086898aa95541bcd2ab39325588dc3332/pkgs/applications/networking/cluster/k3s/default.nix#L199

Unfortunately, k3s's `package-cli` script gzips all of the binaries it packs in there, and gzipping them means automatic runtime dependencies no longer work.

https://github.com/rancher/k3s/blob/03f05f93370f636fd3c5162a06fee54e40f9dd91/scripts/package-cli#L38-L39

**What do we do about this?**

So, how do we fix this?

I've got a few options that I think will work:

1. Don't compress the "data" tarball so automatic runtime dependencies still finds it
    This one's simple, but increases the size of the k3s binary. It might be the right fix if nothing else seems more compelling. I haven't checked the size difference yet.
2. Patch k3s to _not_ use the gzipped data tarball, and instead make the data directory a nix store path.
    I think the data directory is meant to be read-only, which actually makes this pretty attractive. It means more maintenance work and diverging from upstream a bit, which are the main downsides.
3. Patch k3s to not use any bindata stuff at all, just rely on a wrapper script + $PATH
    This one has similar tradeoffs as 2, and in practice is probably pretty similar.
4. Make sure k3s dependencies are all statically compiled & remove the libseccomp dependency.
    Right now, libseccomp seems to be the only dynamically linked dependency, so maybe we can just remove it and ignore this problem? I don't think this is actually viable since removing libseccomp may result in a real reduction in security and break some uses of the package.

I think my current plan is to see how much of a size difference 1 makes, and then spend some time digging into 2/3 to see how much work it actually is.
I am a little wary that 2&3 are diverging from upstream's packaging a bit more than 1, and ends up with an arguably different thing than k3s.

**Notify maintainers**

cc @euank 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 21.03pre248308.5d0e2dedd55 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248308.5d0e2dedd55"`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- k3s
# a list of nixos modules affected by the problem
module:
- k3s
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101734
