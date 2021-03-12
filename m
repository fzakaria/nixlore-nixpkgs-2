From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `runInLinuxImage` seems broken with newer Fedora distros
Date: Fri, 12 Mar 2021 11:45:50 +0000
Message-ID: <116046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116046
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When adding Fedora 33 to `pkgs/build-support/vm/default.nix` like this:

```nix
...
    fedora33x86_64 =
      let version = "33";
      in {
        name = "fedora-${version}-x86_64";
        fullName = "Fedora ${version} (x86_64)";
        packagesList = pkgs.fetchurl rec {
          url = "mirror://fedora/linux/releases/${version}/Everything/x86_64/os/repodata/${sha256}-primary.xml.gz";
          sha256 = "33597aca15687a91340fcf7f4cc6341416709dd0a28938fe83a9844e9dd20c00";
        };
        urlPrefix = "mirror://fedora/linux/releases/${version}/Everything/x86_64/os";
        archs = ["noarch" "x86_64"];
        packages = [];
        unifiedSystemDir = true;
      };
...
```

this change basically only contains two changes: a new hash and version `33`.

When running for example `nix-build pkgs/build-support/vm/test.nix -A buildPatchelfRPM` in combination with this new fedora33 image, the `cpio` process proclaims that the content of the rpms is garbage.

Using `${libarchive}/bin/bsdcpio` in place seems to work.

But then, at the later stage `ldconfig` and `rpm` don't run in the chroot, i get the error message `failed to run command ... No such file or directory`. I double-checked that the file is there and executable. `ldd` says that it's partly linked against /nix/store paths and although these are accessible i can't say why they don't execute.

I am not sure how to fix this:

- is this the wrong `rpm` and `ldconfig` executable in that chroot?
- are the fedora packages different in a way that this can't work any longer?
- does the chroot need to be adapted at more spots?

/cc @lsix @symphorien @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116046
