From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox segfaults immediately when started (if using hardened NixOS profile)
Date: Mon, 14 Sep 2020 08:29:13 +0000
Message-ID: <97898.c691904785@nixpkgs.nixlore.dev>
In-Reply-To: <97898@nixpkgs.nixlore.dev>
References: <97898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97898#issuecomment-691904785
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it appears that this is a known issue: https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-609502734. Setting the memory allocator back to libc fixes the problem:

```
environment.memoryAllocator.provider = "libc";
```

It would be nice if this were documented, though I get that using the hardened profile is not exactly common.
