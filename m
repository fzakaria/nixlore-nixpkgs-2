From: "codingkoi" <codingkoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.03: `nixos-rebuild --upgrade`failing due to fontforge-20200314 build failure
Date: Tue, 22 Sep 2020 15:14:34 +0000
Message-ID: <98475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98475
X-GitHub-Login: codingkoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Apologies if there was already a closed ticket about this. Issue search breaks when I try to look for closed tickets related to "fontforge" giving me the Github unicorn error page._

**Describe the bug**
I've been stuck unable to update my system because `fontforge-20200314` is failing to build. A truncated version of the build log:
```
CMake Error at /nix/store/acw9iism5wr6mxaq54h306bbxnl27n63-cmake-3.16.3/share/cmake-3.16/Modules/FindPackageHandleStandardArgs.cmake:146 (message):
  Could NOT find Python3 (missing: Python3_EXECUTABLE Python3_LIBRARIES
  Python3_INCLUDE_DIRS Development Interpreter) (Required is at least version
  "3.3")
Call Stack (most recent call first):
  /nix/store/acw9iism5wr6mxaq54h306bbxnl27n63-cmake-3.16.3/share/cmake-3.16/Modules/FindPackageHandleStandardArgs.cmake:393 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/acw9iism5wr6mxaq54h306bbxnl27n63-cmake-3.16.3/share/cmake-3.16/Modules/FindPython/Support.cmake:2214 (find_package_handle_standard_args)
  /nix/store/acw9iism5wr6mxaq54h306bbxnl27n63-cmake-3.16.3/share/cmake-3.16/Modules/FindPython3.cmake:300 (include)
  cmake/PackageUtils.cmake:41 (find_package)
  CMakeLists.txt:137 (find_package_auto)


-- Configuring incomplete, errors occurred!
See also "/build/fontforge-20200314/build/CMakeFiles/CMakeOutput.log".
See also "/build/fontforge-20200314/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/hr7lxgd2lwz0fk7b2h7g1a3ir1z5s5jh-fontforge-20200314.drv' failed with exit code 1
```
Seems like an issue with Python? I'm also not sure why this is being pulled in as it's not currently listed in my `/nix/store` so it must be a new dependency.

**To Reproduce**
I'm not sure how useful these steps will be given that it could be dependent on some state that I'm not sure how to convey. I would hope it's not given the statelessness of Nix, but :shrug:

Steps to reproduce the behavior:
1. run `sudo nixos-rebuild boot --upgrade`
2. see the error

**Expected behavior**
A successful system upgrade.

**Additional context**
Not sure what else is needed, but I'm happy to provide anything that might help.

**Notify maintainers**

@alyssais ? Sorry if this isn't relevant to your changes

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev
copying path '/nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.50, NixOS, 20.03.2491.6a00eba02a3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(jeremy): `"unstable-20.09pre234194.8d05772134f"`
 - channels(root): `"nixos-20.03.3007.21d8e70a69f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98475
