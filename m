From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages_10_1.cudatoolkit: postFixup broken
Date: Wed, 19 Jul 2023 23:29:45 +0000
Message-ID: <244429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244429
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ nix-build -A python3Packages.caffeWithCuda
...
> patchelf: getting info about '/nix/store/ixjdw1wbz64f9wk96md1xd7b60xlv2ik-cudatoolkit-10.1.243/lib64/libnvrtc.so': No such file or directory
...
For full logs, run 'nix log /nix/store/n1girlx7gmxmdfks834gp0zkxsxn6rlx-cudatoolkit-10.1.243.drv'
```
Cf. https://github.com/NixOS/nixpkgs/blob/d3185b8a568d81a4dab14f9e19a632fc857bd49f/pkgs/development/compilers/cudatoolkit/common.nix#L181

### Possible solution
```
while IFS= read ... ; do
  patchelf ...
done < <(find ...)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244429
