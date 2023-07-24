From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cudaPackages_10.cudatoolkit` build failure: "lib64/libnvrtc.so': No such file or directory"
Date: Mon, 24 Jul 2023 18:13:00 +0000
Message-ID: <245218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245218
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`cudaPackages_10.cudatoolkit` is failing to build on master, latest commit 3e36355e44999d194185c4f974e3d3961b447986 at the time of writing.

### Steps to reproduce

1. Checkout 3e36355e44999d194185c4f974e3d3961b447986
2. `nix-build -A cudaPackages_10.cudatoolkit`

Observe the failure:

```
...
post-installation fixup
patchelf: getting info about '/nix/store/vcyd8pbkmb1nycbmdiv6kppj5f6h5554-cudatoolkit-10.2.89/lib64/libnvrtc.so': No such file or directory
/nix/store/psz0nm66wgzs0nx8yg80l4gks5rlkwnn-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/vv4hgrjh894imf53b8dg03337bm2bfdz-cudatoolkit-10.2.89.drv' failed with exit code 1
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1037-gcp, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245218
