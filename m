From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldb: fix python lldb library
Date: Mon, 07 Jun 2021 16:44:29 +0000
Message-ID: <126091.c856095540@nixpkgs.nixlore.dev>
In-Reply-To: <126091@nixpkgs.nixlore.dev>
References: <126091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126091#issuecomment-856095540
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch does not apply to some versions:

```

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/s1691654/.cache/nixpkgs-review/pr-126091/build.nix
error: builder for '/nix/store/j4padbci087jrbzrqmsbkhr5ax2nywy3-lldb-7.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > applying patch /nix/store/7gxywkbcspm0816zjy2dsg2rx4j4i41k-gnu-install-dirs.patch
       > patching file CMakeLists.txt
       > patching file cmake/modules/AddLLDB.cmake
       > patching file cmake/modules/LLDBConfig.cmake
       > patching file tools/intel-features/CMakeLists.txt
       > patching file cmake/modules/LLDBStandalone.cmake
       > patch unexpectedly ends in middle of line
       > Hunk #1 FAILED at 62.
       > 1 out of 1 hunk FAILED -- saving rejects to file cmake/modules/LLDBStandalone.cmake.rej
       For full logs, run 'nix log /nix/store/j4padbci087jrbzrqmsbkhr5ax2nywy3-lldb-7.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/z6bw043nqb93957nryw5p8j6vkm0q2b4-coreclr-2.0.7.drv' failed to build
error: builder for '/nix/store/a9gwp3q51f4lxgss3ayzn88dz1c06hp5-lldb-8.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > applying patch /nix/store/9aay8im1hw7xmgyvnbpaf3la04rvxznc-gnu-install-dirs.patch
       > patching file CMakeLists.txt
       > patching file cmake/modules/AddLLDB.cmake
       > patching file cmake/modules/LLDBConfig.cmake
       > patching file tools/intel-features/CMakeLists.txt
       > patching file cmake/modules/LLDBStandalone.cmake
       > patch unexpectedly ends in middle of line
       > Hunk #1 FAILED at 62.
       > 1 out of 1 hunk FAILED -- saving rejects to file cmake/modules/LLDBStandalone.cmake.rej
       For full logs, run 'nix log /nix/store/a9gwp3q51f4lxgss3ayzn88dz1c06hp5-lldb-8.0.1.drv'.
error: builder for '/nix/store/9ycf1danp60i2rp2s47gxib0hjrz8aj2-lldb-5.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #1 succeeded at 404 (offset 5 lines).
       > applying patch /nix/store/wmd15yk0fwd5r9bfx3xilz22vianlvi4-gnu-install-dirs.patch
       > patching file CMakeLists.txt
       > patching file cmake/modules/AddLLDB.cmake
       > patching file cmake/modules/LLDBConfig.cmake
       > patching file tools/intel-mpx/CMakeLists.txt
       > patching file cmake/modules/LLDBStandalone.cmake
       > patch unexpectedly ends in middle of line
       > Hunk #1 FAILED at 62.
       > 1 out of 1 hunk FAILED -- saving rejects to file cmake/modules/LLDBStandalone.cmake.rej
       For full logs, run 'nix log /nix/store/9ycf1danp60i2rp2s47gxib0hjrz8aj2-lldb-5.0.2.drv'.
error: builder for '/nix/store/hv040wxn4jk5idnrikwal24b084xi7zq-lldb-6.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #1 succeeded at 404 (offset 5 lines).
       > applying patch /nix/store/40yhaj6mc3xgsa2vbmszj02i4k6sijbl-gnu-install-dirs.patch
       > patching file CMakeLists.txt
       > patching file cmake/modules/AddLLDB.cmake
       > patching file cmake/modules/LLDBConfig.cmake
       > patching file tools/intel-features/CMakeLists.txt
       > patching file cmake/modules/LLDBStandalone.cmake
       > patch unexpectedly ends in middle of line
       > Hunk #1 FAILED at 62.
       > 1 out of 1 hunk FAILED -- saving rejects to file cmake/modules/LLDBStandalone.cmake.rej
       For full logs, run 'nix log /nix/store/hv040wxn4jk5idnrikwal24b084xi7zq-lldb-6.0.1.drv'.
error: 5 dependencies of derivation '/nix/store/vvsqdajd0r28hygq1fy3m59vaypfxad4-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/126091

1 package marked as broken and skipped:
jucipp

5 packages failed to build:
coreclr lldb_5 lldb_6 lldb_7 lldb_8
```
