From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 17:28:27 +0000
Message-ID: <247714.c1670024140@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#issuecomment-1670024140
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's also the option of using zig.setupHook = ./setup-hook.sh, without a passthru. 

And a useless (and possibly mass) rebuild as a gift? No, I'll pass.

I am following the idea of `wafHook`, it's way better imho, because

1. No mass rebuild because of a shell script;
2. Allows the choice between a naked Zig and a zigHook.

(A passthru could be an option, since it doesn't trigger a rebuild.)

----------

> - within the `zig` package

No-op rebuild. No.

> - as `passthru`s (`zig.hook`, `zig_0_9.setupHook`)

Nice.

> - as separate attributes (`zigHook`, `zig0_11Hook`, `zigHook0_9`)

Don't Repeat Yourself principle. No.

> - be separated into multiple hooks that handle each phase

Combinatorial explosion? Looks problematic to me.
