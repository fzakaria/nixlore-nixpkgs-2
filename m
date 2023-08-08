From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 15:49:27 +0000
Message-ID: <247714.c1669872535@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#issuecomment-1669872535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still a bit unsure how to expose the hooks, whether it should be within the `zig` package, as a `passthru`s (`zig.hook`, `zig_0_9.setupHook`), a separate attribute (`zigHook`, `zig0_11Hook`, `zigHook0_9`), or be separated into multiple hooks that handle each phase

There's also the option of using `zig.setupHook = ./setup-hook.sh`, without a passthru. This is the most common option in nixpkgs of them all, just like simply adding `cmake` to `nativeBuildInputs` automagically makes `mkDerivation` use `cmake.setupHook`'s phases to build the package.
