From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchhg just started failed with SSL errors?
Date: Sat, 28 Nov 2020 04:01:08 +0000
Message-ID: <105202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105202
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I haven't changed anything locally, yet this started failing:

```
++ nix-prefetch --output raw -E '(import ./packages.nix).obs-wlrobs' --rev a31f4ce969bf
warning: unknown setting 'experimental-features'
warning: unknown setting 'experimental-features'
The package wlrobs-bcc570977627 will be fetched as follows:
> fetchhg {
>   rev = "a31f4ce969bf";
>   sha256 = "1faiq2gdb7qis3m1hilm4pz8lkmkab75vzm608dbiazahhybf96p";
>   url = "https://hg.sr.ht/~scoopta/wlrobs";
> }

warning: unknown setting 'experimental-features'
error: error: --- Error --- nix-daemon
builder for '/nix/store/q56w8697f6xndv1wkkdwlnwrpvfn6gy8-hg-archive.drv' failed with exit code 255; last 3 log lines:
  getting https://hg.sr.ht/~scoopta/wlrobs (a31f4ce969bf) into /nix/store/6x3xaryr89nsizld5gw83d3kh82nl8xf-hg-archive
  (an attempt was made to load CA certificates but none were loaded; see https://mercurial-scm.org/wiki/SecureConnections for how to configure Mercurial to avoid this error)
  abort: error: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1124)
+ newsha256=
```

What's going on? As far as I can tell, `hg.sr.ht` is presenting a valid SSL certificate that Firefox trusts.

Thanks in advance...

EDIT:

this is with current `nixos-unstable`: 2247d824fe07f16325596acc7faa286502faffd1

**To Reproduce**
Steps to reproduce the behavior:
1. Try to build something with a source set the fetchhg shown in the error

**Expected behavior**
I expect it to use the system SSL certs to fetchhg and it to succeed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105202
