From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 08 Aug 2022 11:10:06 +0000
Message-ID: <170215.c1207985547@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1207985547
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson, let me know what you think of 9fc784383ab6.

I tried it with this:

```
  gcc = {
    abi = "elfv2";
    cpu = "e6500";
  };
```

and the build of `powerpc64-unknown-linux-gnu-stage-static-gcc-debug` at least got past the configure step.

> I think if we want to enable this, could it be a configurable option?

I've also added the ability to override this behavior with `gcc.long-double-format` in 428d4cb.
