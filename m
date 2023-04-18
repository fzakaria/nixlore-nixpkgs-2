From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.7 -> 1.8
Date: Tue, 18 Apr 2023 21:14:03 +0000
Message-ID: <226371.c1513802900@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371#issuecomment-1513802900
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to keep a log of what I have committed:

- initial: pcre was defined as pcre2 on `crystal_1_8` and `crystal` - It prompted the first review to fail on all packages except crystal
- https://github.com/NixOS/nixpkgs/pull/226371/commits/35f5549e29e0056eb379ad8d24475482bfd87d79: pcre2 was included in crystal but pcre1 was only used in crystal < 1.8 and not 1.8 - same issue as the initial
- https://github.com/NixOS/nixpkgs/pull/226371/commits/70cc7966aa62905e6b8f06b1503fb6fe2261fdfc: pcre2 and pcre1 are included - issues got fixed

> About that failing spec, it's a bit hard to trace what exactly is being built there. I suppose it's a nix package for https://github.com/luckyframework/teeplate ? Do you know where that's defined?

I don't think it has to do with teeplate specifically but rather the passthru https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/crystal/build-package.nix since it happens locally for ameba too (the passthru is used to build crystal apps and it deals with their shards (hence teeplate))

> Just built `lucky-cli` with `pcre2` without any problem.

I assume you built it without `pcre` included, right? Because right now it also builds but `pcre` is also required.

> For crystal <1.8 you could just choose the right `pcre` conditionally.

I think the initial commit was the ideal solution - using pcre2 on crystal >= 1.8 and pcre1 on < 1.8, but building crystal packages didn't work, any guidance or suggestions on how to deal with it are welcome!
