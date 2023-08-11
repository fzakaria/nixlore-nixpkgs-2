From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build fortran programs that link to HDF5-fortran
Date: Fri, 11 Aug 2023 09:09:13 +0000
Message-ID: <248503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248503
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have been trying to build a complex set of scientific libraries (if interested, see e.g. <https://github.com/nialov/nix-extra/blob/feat-package-dfnworks/overlays/packages/pflotran/default.nix>) but have gotten stuck on getting one of them to build with successful linking `hdf5-fortran`. The build fails with log messages as follows:

~~~
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: main.f90:(.text+0x773): undefined reference to `__h5f_MOD_h5fclose_f'
~~~

### Steps To Reproduce

I have isolated the problem to a simple `nix` project here:

<https://github.com/nialov/hdf5-fortran-test>

I am building a fortran example from here: <https://portal.hdfgroup.org/display/HDF5/Examples+by+API> (Read / Write to External Dataset). The code is found in the `main.f90` file in the repository. The could be truncated to e.g. just `CALL h5open_f(hdferr)` and the error would persist. I just wanted to have a known working `fortran` example so I could try to isolate the problem further. But the code logic is irrelevant as I understand.

Steps to reproduce the behavior:
1. `nix build github:nialov/hdf5-fortran-test#`

### Expected behavior

I expected the build to work.

### Additional context

I have tried every linking method, flags and so on that I could think of. But nothing has produced results. It is entirely possible I am missing something basic and fundamental here as I am not a `fortran` developer by any means. But I am not able to find examples in `nixpkgs` that could provide help.

### Notify maintainers

No maintainers are set for `hdf5` but I saw @Stunkymonkey to have done some recent additions. Sorry for the tag if not valid!

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.20230712.2de8efe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/3j9garb3574mxikwbi6zn594j8mjd19s-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248503
