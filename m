From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 22:49:21 +0000
Message-ID: <108262.c753687408@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753687408
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to guess, I'd blame this on `30123 openat(AT_FDCWD, "/nix/store/assb564j5d9dpamqcy33l15crs07hxka-malloc-provider-scudo/lib/libclang_rt.scudo-x86_64.so", O_RDONLY|O_CLOEXEC) = 3 <0.000073>`
Can you try deleting `/etc/ld-nix.so.preload` and running any of this again?

The relevant configuration option is `environment.memoryAllocator.provider`.
