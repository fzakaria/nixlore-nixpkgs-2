From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] firefox: 93.0 -> 94.0; firefox-esr-91: 91.2.0esr -> 91.3.0esr; firefox-esr-78: mark insecure; firefox-esr: redirect to firefox-esr-91]
Date: Tue, 02 Nov 2021 23:31:22 +0000
Message-ID: <144296.c958411386@nixpkgs.nixlore.dev>
In-Reply-To: <144296@nixpkgs.nixlore.dev>
References: <144296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144296#issuecomment-958411386
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of `firefox` (94) fails for me with this:
```
 0:10.73 ERROR: Rust compiler 1.52.1 is too old.
 0:10.73 
 0:10.73 To compile Rust language sources please install at least
 0:10.73 version 1.53.0 of the 'rustc' toolchain (or, if using nightly,
 0:10.73 at least one version newer than 1.53.0) and make sure it is
 0:10.73 first in your path.
 0:10.73 
 0:10.73 You can verify this by typing 'rustc --version'.
 0:10.73 
 0:10.73 If you have the 'rustup' tool installed you can upgrade
 0:10.73 to the latest release by typing 'rustup update'. The
 0:10.73 installer is available from https://rustup.rs/
 0:10.73 
Error running mach:

    ['configure', '--prefix=/nix/store/nqkay9xqrc0biavnf1x37df4qplqsm8w-firefox-unwrapped-94.0', '--enable-application=browser', '--with-system-jpeg', '--with-system-zlib', '--with-system-libevent', '--with-system-libvpx', '--with-system-png', '--with-system-icu', '--enable-system-ffi', '--enable-system-pixman', '--disable-tests', '--disable-necko-wifi', '--disable-updater', '--enable-jemalloc', '--enable-default-toolkit=cairo-gtk3-wayland', '--with-libclang-path=/nix/store/21b8gqffr9cm3mg2sgsw5bkqrqfp4kk2-clang-11.1.0-lib/lib', '--with-system-nspr', '--with-system-nss', '--enable-lto', '--disable-elf-hack', '--enable-linker=lld', '--enable-alsa', '--enable-pulseaudio', '--enable-ffmpeg', '--enable-negotiateauth', '--enable-webrtc', '--disable-crashreporter', '--disable-debug', '--enable-optimize', '--enable-strip', '--enable-release', '--enable-official-branding', '--with-google-location-service-api-keyfile=/build/ga', '--with-google-safebrowsing-api-keyfile=/build/ga']

The error occurred in code that was called by the mach command. This is either
a bug in the called code itself or in the way that mach is calling it.
You can invoke |./mach busted| to check if this issue is already on file. If it
isn't, please use |./mach busted file configure| to report it. If |./mach busted| is
misbehaving, you can also inspect the dependencies of bug 1543241.

If filing a bug, please include the full output of mach, including this error
message.

The details of the failure are as follows:

Exception: Process executed with non-0 exit code 1: ['/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/bin/python3', '/build/firefox-94.0/configure.py', '--prefix=/nix/store/nqkay9xqrc0biavnf1x37df4qplqsm8w-firefox-unwrapped-94.0', '--enable-application=browser', '--with-system-jpeg', '--with-system-zlib', '--with-system-libevent', '--with-system-libvpx', '--with-system-png', '--with-system-icu', '--enable-system-ffi', '--enable-system-pixman', '--disable-tests', '--disable-necko-wifi', '--disable-updater', '--enable-jemalloc', '--enable-default-toolkit=cairo-gtk3-wayland', '--with-libclang-path=/nix/store/21b8gqffr9cm3mg2sgsw5bkqrqfp4kk2-clang-11.1.0-lib/lib', '--with-system-nspr', '--with-system-nss', '--enable-lto', '--disable-elf-hack', '--enable-linker=lld', '--enable-alsa', '--enable-pulseaudio', '--enable-ffmpeg', '--enable-negotiateauth', '--enable-webrtc', '--disable-crashreporter', '--disable-debug', '--enable-optimize', '--enable-strip', '--enable-release', '--enable-official-branding', '--with-google-location-service-api-keyfile=/build/ga', '--with-google-safebrowsing-api-keyfile=/build/ga']

  File "/build/firefox-94.0/python/mozbuild/mozbuild/build_commands.py", line 254, in configure
    return driver.configure(
  File "/build/firefox-94.0/python/mozbuild/mozbuild/controller/building.py", line 1526, in configure
    status = self._run_command_in_objdir(
  File "/build/firefox-94.0/python/mozbuild/mozbuild/base.py", line 853, in _run_command_in_objdir
    return self.run_process(cwd=self.topobjdir, **args)
  File "/build/firefox-94.0/python/mach/mach/mixin/process.py", line 174, in run_process
    raise Exception(
```
