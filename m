From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: require argc to be at least one
Date: Wed, 26 Jan 2022 11:00:33 +0000
Message-ID: <156822.c1022090234@nixpkgs.nixlore.dev>
In-Reply-To: <156822@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822#issuecomment-1022090234
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xfix: Does the assertion work in release builds? It very well might, but it seems to me that undefining `NDEBUG` *after* `<assert.h>` has been included, as is done in wrapper.c, won't affect the `assert()` macro, which is the explicit purpose.

>  If NDEBUG is defined as a macro name **at the point in the source file where <assert.h> is included,** the assert macro is defined simply as
>
>         #define assert(ignore) ((void)0)

\- http://port70.net/~nsz/c/c89/c89-draft.html#4.2

https://github.com/NixOS/nixpkgs/blob/2b214f0a824bacd87bac1cfe09007a632959a0d4/nixos/modules/security/wrappers/wrapper.c#L1-L22
