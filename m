From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 16:48:57 +0000
Message-ID: <138178.c925104467@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-925104467
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example of the kind of segfault you get mixing NSS modules from different glibc releases. Running `getent` with `libnss_mymachine` from the same glibc, I get:

```
$ LD_LIBRARY_PATH=$(nix build --json nixpkgs/nixos-20.03#systemd | jq -r .[].outputs.out)/lib nix shell nixpkgs/nixos-20.03#glibc.bin -c getent hosts homepage
fe80::88eb:9ff:fe83:2e09 homepage
```

But using `getent` from 20.03 and `libnss_mymachine` from 21.05 crashes:

```
$ LD_LIBRARY_PATH=$(nix build --json nixpkgs/nixos-21.05#systemd | jq -r .[].outputs.out)/lib nix shell nixpkgs/nixos-20.03#glibc.bin -c getent hosts homepage
Segmentation fault (core dumped)
```

But with some combos, the NSS module silently fails to load:

```
$ LD_LIBRARY_PATH=$(nix build --json nixpkgs/nixos-21.05#systemd | jq -r .[].outputs.out)/lib nix shell nixpkgs/nixos-20.09#glibc.bin -c getent hosts homepage
(no output)
```

So a global NSS directory will basically make it impossible to use older binaries on NixOS. We already encounter that problem with OpenGL, but I would prefer not to make this problem bigger...
