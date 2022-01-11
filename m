From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Tue, 11 Jan 2022 08:40:31 +0000
Message-ID: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to launch the linux version of the steam game 'The Eternal Castle [REMASTERED]' results in a crash and the message 'Segmentation fault (core dumped)'. A gdb back trace contains the following:
```
Thread 1 "TheEternalCastl" received signal SIGSEGV, Segmentation fault.
0x00007ffff7d9eb00 in curl_multi_remove_handle () from /steamrt/amd64/usr/lib/x86_64-linux-gnu/libcurl-gnutls.so.4
(gdb) backtrace
#0  0x00007ffff7d9eb00 in curl_multi_remove_handle () from /steamrt/amd64/usr/lib/x86_64-linux-gnu/libcurl-gnutls.so.4
#1  0x0000000001445946 in ?? ()
#2  0x00000000016a9e7f in ?? ()
#3  0x000000000159b4fe in ?? ()
#4  0x000000000159b8ef in ?? ()
#5  0x0000000001406b52 in ?? ()
#6  0x00007ffff6e19780 in __libc_start_main () from /lib64/libc.so.6
#7  0x000000000040a1f5 in ?? ()
#8  0x00007fffffffbab8 in ?? ()
#9  0x000000000000001c in ?? ()
#10 0x0000000000000001 in ?? ()
#11 0x00007fffffffc0e5 in ?? ()
#12 0x0000000000000000 in ?? ()
(gdb) quit
```
Steam uses a custom override to define curl in the fhs-env [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/fhsenv.nix#L189)  (and [appimage-run](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L109)). This compiles curl against `gnutls` and requires additional [libraries](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/curl/default.nix#L130-L134) at runtime. Since curl is being overridden as a one-liner only the `.bin` output is being passed by default leaving `libcurl-gnutls.so*` out of the built fhs-env.

Work around then becomes.
```
  nixpkgs.config.packageOverrides = let
    curlWithGnuTls = (pkgs.curl.override { 
      gnutlsSupport = true; 
      opensslSupport = false; 
    });
  in pkgs: {
    steam = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [
        # The Eternal Castle [REMASTERED]
        curlWithGnuTls # curl as already defined by steam 
        curlWithGnuTls.out # missing /lib contents
      ];
    };
  };
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch 'The Eternal Castle [REMASTERED]' via the linux release (not the proton compatibility mode which can also fix the issue)
2. See seg fault + crash

### Expected behavior
Game launches

### Additional context
This is likely a problem for fhsenv wrappers (affecting steam and appimage) or an issue with ether the way curl is packaged (affecting ~6 packages).

### Notify maintainers
@jagajaga (steam maintainer). Steam likely needs two dependencies added to fhs-env to allow curl + gnutls to function.
@ShamrockLee (appimage maintainer). Appimage may? need similar dependency changes as it also uses `curl.override...` to use gnutls
Curl maintainer maybe interested if curl.override needs to be catered for differently in the curl package.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 22.05 (Quokka)`
```
Additional details:

  Incorrect workaround
https://steamcommunity.com/app/751780/discussions/1/1639787494965532434/ Suggests this sort of failure for a different game was a packaging issue on Arch. Suggested fix in that case involved pulling the instance of curl packaged by debian and changing LD_LIBRARY_PATH to use it instead. That results in
```
./TheEternalCastle: error while loading shared libraries: libssh2.so.1: cannot open shared object file: No such file or directory
```
So still missing a dependency.

What's the full set of deps needed if we swap in the debian version of libcurl?

Looking at the way curl builds suggests at least `gnutls` needs to be present to set the correct flag value https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/curl/default.nix#L100 so it probably also needs to be present in the fhsenv for steam. Adding this fixes the segfault and results in the same shared lib issue as the debian version.

Adding both `gnutls` and `libssh2` successfully allows the game to launch. Workaround is then the following:
Download the debian version of libcurl via link in the steam issue. Move it to `.../steamapps/common/The Eternal Castle...`
Add the deps that copy of libcurl expects to the steam-fhs as follows:
```
  nixpkgs.config.packageOverrides = pkgs: {
    steam = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [
        gnutls
        libssh2
      ];
    };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154479
