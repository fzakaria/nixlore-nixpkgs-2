From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Allow the linker to be chosen independently
Date: Wed, 12 May 2021 23:43:57 +0000
Message-ID: <122778.c840172878@nixpkgs.nixlore.dev>
In-Reply-To: <122778@nixpkgs.nixlore.dev>
References: <122778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122778#issuecomment-840172878
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the firefox build on x86_64-linux.

```
 0:09.91(B checking for linker...(B
 0:09.92(B DEBUG: Executing: `/nix/store/l9fklk5dj4b4gzpc28d16ckfq5y1i1xk-clang-wrapper-11.1.0/bin/clang -std=gnu99 -fuse-ld=lld -Wl,--version`(B
 0:09.92(B ERROR: Could not use lld as linker(B
Error running mach:

    ['configure', '--prefix=/nix/store/dr9fplxh68mc0314d1x8fvrz1ggvkvln-firefox-unwrapped-88.0.1', '--enable-application=browser', '--with-system-jpeg', '--with-system-zlib', '--with-system-libevent', '--with-system-libvpx', '--with-system-png', '--with-system-icu', '--enable-system-ffi', '--enable-system-pixman', '--disable-tests', '--disable-necko-wifi', '--disable-updater', '--enable-jemalloc', '--enable-default-toolkit=cairo-gtk3-wayland', '--with-libclang-path=/nix/store/jlzl1c2w1d884ykzlmpby102y1rdzzw3-clang-11.1.0-lib/lib', '--with-system-nspr', '--with-system-nss', '--enable-lto', '--disable-elf-hack', '--enable-linker=lld', '--enable-alsa', '--enable-pulseaudio', '--enable-ffmpeg', '--enable-negotiateauth', '--enable-webrtc', '--disable-crashreporter', '--disable-debug', '--enable-optimize', '--enable-strip', '--enable-release', '--enable-official-branding', '--with-google-location-service-api-keyfile=/build/ga', '--with-google-safebrowsing-api-keyfile=/build/ga']

The error occurred in code that was called by the mach command. This is either
a bug in the called code itself or in the way that mach is calling it.
You can invoke |./mach busted| to check if this issue is already on file. If it
isn't, please use |./mach busted file configure| to report it. If |./mach busted| is
misbehaving, you can also inspect the dependencies of bug 1543241.

If filing a bug, please include the full output of mach, including this error
message.

The details of the failure are as follows:

Exception: Process executed with non-0 exit code 1: ['/nix/store/pxhyfgz2c7y5n35hjphdi0ady7xdl4sm-python3-3.8.9/bin/python3', '/build/firefox-88.0.1/configure.py', '--prefix=/nix/store/dr9fplxh68mc0314d1x8fvrz1ggvkvln-firefox-unwrapped-88.0.1', '--enable-application=browser', '--with-system-jpeg', '--with-system-zlib', '--with-system-libevent', '--with-system-libvpx', '--with-system-png', '--with-system-icu', '--enable-system-ffi', '--enable-system-pixman', '--disable-tests', '--disable-necko-wifi', '--disable-updater', '--enable-jemalloc', '--enable-default-toolkit=cairo-gtk3-wayland', '--with-libclang-path=/nix/store/jlzl1c2w1d884ykzlmpby102y1rdzzw3-clang-11.1.0-lib/lib', '--with-system-nspr', '--with-system-nss', '--enable-lto', '--disable-elf-hack', '--enable-linker=lld', '--enable-alsa', '--enable-pulseaudio', '--enable-ffmpeg', '--enable-negotiateauth', '--enable-webrtc', '--disable-crashreporter', '--disable-debug', '--enable-optimize', '--enable-strip', '--enable-release', '--enable-official-branding', '--with-google-location-service-api-keyfile=/build/ga', '--with-google-safebrowsing-api-keyfile=/build/ga']

  File "/build/firefox-88.0.1/python/mozbuild/mozbuild/build_commands.py", line 177, in configure
    return driver.configure(
  File "/build/firefox-88.0.1/python/mozbuild/mozbuild/controller/building.py", line 1529, in configure
    status = self._run_command_in_objdir(
  File "/build/firefox-88.0.1/python/mozbuild/mozbuild/base.py", line 897, in _run_command_in_objdir
    return self.run_process(cwd=self.topobjdir, **args)
  File "/build/firefox-88.0.1/python/mach/mach/mixin/process.py", line 176, in run_process
    raise Exception(
builder for '/nix/store/lq1xykqwb7nz6n79ax480kwshggw82lh-firefox-unwrapped-88.0.1.drv' failed with exit code 1
```
