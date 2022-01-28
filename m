From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: require argc to be at least one
Date: Fri, 28 Jan 2022 11:26:38 +0000
Message-ID: <156822.rc794422372@nixpkgs.nixlore.dev>
In-Reply-To: <156822.rc794403724@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev> <156822.rc794403724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822#discussion_r794422372
X-GitHub-Login: sugar700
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

Yeah, probably should be parenthesized, fixed.
