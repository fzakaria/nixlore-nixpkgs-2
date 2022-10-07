From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Fri, 07 Oct 2022 20:09:21 +0000
Message-ID: <194514.rc990466574@nixpkgs.nixlore.dev>
In-Reply-To: <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r990466574
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,41 @@ rec {
>      then v
>      else k: v;
>  
> +  /*
> +    Make a function lazy in its arguments.

```suggestion
    Make a function lazy in its argument.
```

I don't like how this detail matters, but it does because there's only one actual argument here, the destructuring only makes it seem like multiple arguments. And lazy in argument**s** could be interpreted as making the attribute values lazy instead of strict (but that part is always lazy)
