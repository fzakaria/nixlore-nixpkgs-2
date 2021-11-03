From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] firefox: 93.0 -> 94.0; firefox-esr-91: 91.2.0esr -> 91.3.0esr; firefox-esr-78: mark insecure; firefox-esr: redirect to firefox-esr-91]
Date: Wed, 03 Nov 2021 14:57:10 +0000
Message-ID: <144296.c959340286@nixpkgs.nixlore.dev>
In-Reply-To: <144296@nixpkgs.nixlore.dev>
References: <144296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144296#issuecomment-959340286
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

91 esr also complains about the rust being too old:
```
 0:10.25 ERROR: Rust compiler 1.45.2 is too old.
 0:10.25 
 0:10.25 To compile Rust language sources please install at least
 0:10.25 version 1.51.0 of the 'rustc' toolchain (or, if using nightly,
 0:10.25 at least one version newer than 1.51.0) and make sure it is
 0:10.25 first in your path.
 0:10.25 
 0:10.25 You can verify this by typing 'rustc --version'.
 0:10.25 
 0:10.25 If you have the 'rustup' tool installed you can upgrade
 0:10.25 to the latest release by typing 'rustup update'. The
 0:10.25 installer is available from https://rustup.rs/
 0:10.25 
Error running mach:

    ['configure', '--prefix=/nix/store/lzf6lb9lzlljb6bln6q49jamj1akya7p-firefox-esr-unwrapped-91.3.0esr', '--enable-application=browser', '--with-system-jpeg', '--with-system-zlib', '--with-system-libevent', '--with-system-libvpx', '--with-system-png', '--with-system-icu', '--enable-system-ffi', '--enable-system-pixman', '--disable-tests', '--disable-necko-wifi'>

The error occurred in code that was called by the mach command. This is either
a bug in the called code itself or in the way that mach is calling it.
You can invoke |./mach busted| to check if this issue is already on file. If it
isn't, please use |./mach busted file configure| to report it. If |./mach busted| is
misbehaving, you can also inspect the dependencies of bug 1543241.

If filing a bug, please include the full output of mach, including this error
message.

The details of the failure are as follows:

Exception: Process executed with non-0 exit code 1: ['/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/bin/python3', '/build/firefox-91.3.0/configure.py', '--prefix=/nix/store/lzf6lb9lzlljb6bln6q49jamj1akya7p-firefox-esr-unwrapped-91.3.0esr', '--enable-application=browser', '--with-system-jpeg', '--with-system-zlib', '--with-system-libevent', '--with-s>

  File "/build/firefox-91.3.0/python/mozbuild/mozbuild/build_commands.py", line 191, in configure
    return driver.configure(
  File "/build/firefox-91.3.0/python/mozbuild/mozbuild/controller/building.py", line 1528, in configure
    status = self._run_command_in_objdir(
  File "/build/firefox-91.3.0/python/mozbuild/mozbuild/base.py", line 845, in _run_command_in_objdir
    return self.run_process(cwd=self.topobjdir, **args)
  File "/build/firefox-91.3.0/python/mach/mach/mixin/process.py", line 176, in run_process
    raise Exception(
```
