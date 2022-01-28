From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: require argc to be at least one
Date: Fri, 28 Jan 2022 11:00:21 +0000
Message-ID: <156822.rc794403724@nixpkgs.nixlore.dev>
In-Reply-To: <156822.patch.2a6a3d2c4762@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev> <156822.patch.2a6a3d2c4762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822#discussion_r794403724
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -16,10 +16,7 @@
>  #include <syscall.h>
>  #include <byteswap.h>
> 
> -// Make sure assertions are not compiled out, we use them to codify
> -// invariants about this program and we want it to fail fast and
> -// loudly if they are violated.
> -#undef NDEBUG
> +#define ASSERT(expr) (expr) ? (void) 0 : assert_failure(#expr)

Question on hygiene here: Wouldn't the result of this define need an additional pair of parentheses to avoid nasty C bugs like:

```c
if (something || ASSERT(1 == 1))
// if (something || (1 == 1) ? (void) 0 : assert_failure("1 == 1"))
```

which would be equal to `(something || 1 == 1) ? void (0) : assert_failure("1 == 1")`?

(I'm not into C for a few years,... but that catched my eye.)

---

Btw I saw that this macro is not (yet) used like this. But it might be at some point...
