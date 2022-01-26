From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix path to opensc-pkcs11 shared lib
Date: Wed, 26 Jan 2022 19:43:53 +0000
Message-ID: <156889.c1022541491@nixpkgs.nixlore.dev>
In-Reply-To: <156889@nixpkgs.nixlore.dev>
References: <156889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156889#issuecomment-1022541491
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```session
$ /nix/store/zj2nmwzj8mgp8a4i324an3xy07arvw9l-rng-tools-6.11/bin/rngd -V
rngd 6.11
Copyright 2001-2004 Jeff Garzik
Copyright 2017 Neil Horman
Copyright (c) 2001 by Philipp Rumpf
This is free software; see the source for copying conditions.  There is NO warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

$ sudo /nix/store/zj2nmwzj8mgp8a4i324an3xy07arvw9l-rng-tools-6.11/bin/rngd -f -t
Initializing available sources
[hwrng ]: Initialization Failed
[rdrand]: Enabling RDSEED rng support
[rdrand]: Initialized
[jitter]: Initializing AES buffer
[jitter]: Enabling JITTER rng support
[jitter]: Initialized
[pkcs11]: No pkcs11 slots available
[pkcs11]: Initialization Failed
Entering test mode...no entropy will be delivered to the kernel
Entropy gathered: 6.402000e+07 bits
Entropy gathered: 6.564000e+07 bits
^C[rdrand]: Shutting down
[jitter]: Shutting down

Entropy rate:  61.38 Mbits/sec averaged over 2 iterations for  2.015 seconds
```
