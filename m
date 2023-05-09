From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Tue, 09 May 2023 20:34:46 +0000
Message-ID: <213862.c1540854965@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1540854965
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

M114 seems to require `libevdev` as new dependency:
```
./ios/chrome/test/wpt/tools/run_clusterfuzz_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash"
patchPhase completed in 35 seconds
configuring
ERROR at //build/config/linux/pkg_config.gni:104:17: Script returned non-zero exit code.
    pkgresult = exec_script(pkg_config_script, args, "value")
                ^----------
Current dir: /tmp/nix-build-chromium-unwrapped-114.0.5696.0.drv-0/chromium-114.0.5696.0/out/Release/
Command: python3 /tmp/nix-build-chromium-unwrapped-114.0.5696.0.drv-0/chromium-114.0.5696.0/build/config/linux/pkg-config.py libevdev
Returned 1.
stderr:

Package libevdev was not found in the pkg-config search path.
Perhaps you should add the directory containing `libevdev.pc'
to the PKG_CONFIG_PATH environment variable
No package 'libevdev' found
Could not run pkg-config.

See //remoting/host/BUILD.gn:232:3: whence it was called.
  pkg_config("libevdev") {
  ^-----------------------
See //BUILD.gn:890:7: which caused the file to be included.
      "//remoting/host:host",
      ^---------------------
note: keeping build directory '/tmp/nix-build-chromium-unwrapped-114.0.5696.0.drv-0'
error: builder for '/nix/store/zv07amm3y57h6ssczx3588bqfk8yjixd-chromium-unwrapped-114.0.5696.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/f3m6f3m596az3k0qcf793ahivlfkcz3b-chromium-dev-114.0.5696.0.drv' failed to build
```
