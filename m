From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: groundwork to enable LLVM/LTO builds
Date: Sun, 11 Jul 2021 07:46:24 +0000
Message-ID: <129806.c877756782@nixpkgs.nixlore.dev>
In-Reply-To: <129806@nixpkgs.nixlore.dev>
References: <129806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129806#issuecomment-877756782
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this message is being sent from my desktop, which is now running a fully-LTO'd kernel built with `clang` and `lld`:
```
❯ env cat /proc/version 
Linux version 5.13.1-xanmod1-cacule (nixbld@localhost) (clang version 12.0.0, LLD 12.0.0) #1-NixOS SMP PREEMPT Tue Jan 1 00:00:00 UTC 1980
```

The changes that enabled this are in commit [926498f](https://github.com/lovesegfault/nix-config/commit/926498f951051982ecc284e3c5e20793fa475e3c) of my config repo. It's extremely hacky right now, and getting this to a non-hacky state will take some more investigation and work upstream.

@samuelgrf See if my approach works for you too :)
