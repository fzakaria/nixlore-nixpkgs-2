From: "Pipeline79" <Pipeline79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package 'self' from https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/interpreters/self crashes on run.
Date: Fri, 06 Aug 2021 13:29:40 +0000
Message-ID: <132896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132896
X-GitHub-Login: Pipeline79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

package self from https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/interpreters/self
crashes on run.



### Steps to reproduce

```

krs@funtoo ~ $ nix-env -i self
installing 'self-2017.1'
building '/nix/store/h0bfil5vy88srcgsprd82757ispb9vxp-user-environment.drv'...
created 24 symlinks in user environment
krs@funtoo ~ $ which Self
/home/krs/.nix-profile/bin/Self
krs@funtoo ~ $ cd .local/share/self/objects/
krs@funtoo objects $ Self

Internal error: signal 11 code 1 addr 0x8 pc 0x8190b60.

VM Version: 2017.1.13, Fri 09 Jul 21 21:06:22 Linux i386

Self process 13447 on funtoo has crashed.
Do you want to:
   1) Quit Self (optionally attempting to write a snapshot)
   2) Try to print the Self stack
   3) Try to return to the Self prompt
   4) Force a core dump
   5) Print the interrupted context registers
Your choice: 3

Cannot return to the prompt - Self is not properly initialized
Self VM fatal error (/build/source/vm/src/any/runtime/interruptedCtx.cpp, line 74): Reached supposedly impossible case

VM Version: 2017.1.13, Fri 09 Jul 21 21:06:22 Linux i386

Self process 13802 on funtoo has crashed.
Do you want to:
   1) Quit Self (optionally attempting to write a snapshot)
   2) Try to print the Self stack
   3) Try to return to the Self prompt
   4) Force a core dump
   5) Print the interrupted context registers
Your choice: 1
Enter snapshot name (hit return to omit snapshot) > blah
Attempting to write a snapshot to `blah
'...done.
Note that it cannot be guaranteed that the snapshot is good.
Even if it appears to start without problems, it is prudent
to verify the state of the system after startup using the
_Verify primitive.  If this reports problems, it is not
wise to continue using the snapshot.
Hit return to exit > 



```


## Technical details

```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/fs4mvc0f27vhf4jv6hy54vmj7m7m8lqb-nix-info
copying path '/nix/store/fs4mvc0f27vhf4jv6hy54vmj7m7m8lqb-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.46_p2-debian-sources, Funtoo, 1.4-release-std-2021-05-29`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(krs): `"nixpkgs-21.05.2050.465daf79b4a"`
 - nixpkgs: `/home/krs/.nix-defexpr/channels/nixpkgs`
 - 

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132896
