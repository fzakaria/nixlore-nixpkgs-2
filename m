From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools refactor: don't use huge `with pkgs;`
Date: Fri, 01 Oct 2021 14:16:17 +0000
Message-ID: <140070.r769027928@nixpkgs.nixlore.dev>
In-Reply-To: <140070@nixpkgs.nixlore.dev>
References: <140070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140070#pullrequestreview-769027928
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> It's a matter of style, I guess...

No, it's not.

`with` messes with the scope in surprising ways. New local variables can shadow the `with`-based references, even when outside the `with` block.

`with` disables Nix's scope checking within the block, delaying undefined reference errors until they're encountered.

`with` makes mechanical refactoring tools unsafe, which is one reason we don't have those tools. It wouldn't support type checking either.

`with` performs worse because the references can't be precomputed into integer offsets into the env stack. This only applies to hot code of course, like `lib` and especially its module system.

Reviewed-by: roberth <roberth@users.noreply.github.com>
