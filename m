From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ledger Live Desktop does not work with Ledger HW devices due to use of fhsUserEnv
Date: Sun, 14 Mar 2021 23:02:41 +0000
Message-ID: <116361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116361
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

From IRC: https://logs.nix.samueldr.com/nixos/2021-03-14#1615762150-1615762514;
```
22:49 <clever> colemickens: fhs-env, i see the problem!
22:49 <clever> daedalus had the exact same issue
22:49 <colemickens> >:(
22:49 * colemickens haha matrix shows it as a quote
22:49 <clever> colemickens: hotplug events from udevd, are fired into the kernel, which then re-broadcasts them over a special socket, to every libudev client listening for hotplug
22:50 <clever> colemickens: when the kernel does that, it will try to preserve the uid of the sender
22:50 <clever> colemickens: but, a non-root namespace (like the fhs-env) cant map root to a uid, for security reasons, so the uid of the sender becomes nobody
22:50 <clever> and libudev actively rejects such messages
22:50 <clever> colemickens: https://github.com/input-output-hk/daedalus/blob/develop/nix/systemd.patch
22:51 <colemickens> I wonder if this is why LLD segfaults in some of these cases on exit :P
22:51 <clever> likely unrelated
22:51 <clever> the above patch, disables that bit of security in libudev
22:51 <clever> running it outside of a fhs-env would also work
22:51 <colemickens> it segfaults in libudev.so.1.7.0[7f60e96f3000+22000]
22:53 <colemickens> clever: sorry if this is a dumb question, but systemd has to be patched system-wide or that "fix" applies client-side?
22:54 <clever> colemickens: client side fix, only the libudev inside the fhs-env needs it
22:55 <clever> colemickens: running it without the fhs-env would likely also work 
```
Looks like we currently just use their appimage:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/blockchains/ledger-live-desktop/default.nix#L16

and our appimage tooling uses buildUserFHSEnv:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L10

It seems like we can either:
1. Stop using `fhsUserEnv` (build from source, maybe?)
2. Patch `libudev` similar to how iohk patches Daedalus.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116361
