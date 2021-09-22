From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 16:13:09 +0000
Message-ID: <138178.c925078084@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-925078084
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this, nscd is still the best solution with the fewest problems.

@flokli 

Responding to your comment on #111194:

> #138178 re-rolls parts of this, by loading nss modules from /run/nss-modules. I didn't add the complicated "multiple paths, separated by colons, read from an environment variable".
>
> We can probably get along with a static set of paths to look in.

Unfortunately I don't think we can, since NSS modules are not always ABI-compatible. At least, I had segfaults mixing NSS modules from different glibc releases. In general, if you have a `libnss_foo` that dynamically links against glibc X, you can't load it into the address space of a program that uses glibc Y. Moving away from nscd also breaks 32-bit apps on 64-bit systems.

I also think the approach in #111194 is much better since it makes the set of NSS modules user-configurable, which is a strict improvement over the current situation in glibc where only root can provide NSS modules.
