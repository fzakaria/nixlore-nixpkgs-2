From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add missing removeAttrs builtin
Date: Wed, 19 Apr 2023 19:39:30 +0000
Message-ID: <227124.c1515277661@nixpkgs.nixlore.dev>
In-Reply-To: <227124@nixpkgs.nixlore.dev>
References: <227124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227124#issuecomment-1515277661
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally very relevant is @roberth's comment [here](https://github.com/NixOS/nix/pull/7447#issuecomment-1514948666):

> Instead of worrying or breaking something, let's just establish that the builtins suck. They're our equivalent of the kernel syscall interface. Have you seen the number of stat calls?
> 
> So `lib` can choose its own sensible name; problem solved.

And I agree with this. So instead of just propagating builtins I'd rather make sure the name and interface of the function is correct, and only using the builtin for speed underneath.

And this is a great example, because `removeAttrs`'s argument ordering is not intuitive, I frequently make this mistake:
```
nix-repl> removeAttrs [ "x" ] { x = 0; } 
error: value is a list while a set was expected

       at «string»:1:1:

            1| removeAttrs [ "x" ] { x = 0; }
             | ^

nix-repl> removeAttrs { x = 0; } [ "x" ] 
{ }
```

Unfortunately just flipping around the order for `lib.attrsets.removeAttrs` would be way more confusing. But let's think about alternatives a bit.
