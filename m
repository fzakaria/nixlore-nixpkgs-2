From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are we supposed to use clang-unwrapped multi-output?
Date: Thu, 24 Jun 2021 22:32:47 +0000
Message-ID: <128016.c867997257@nixpkgs.nixlore.dev>
In-Reply-To: <128016@nixpkgs.nixlore.dev>
References: <128016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128016#issuecomment-867997257
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is easily reproduced with:
```
echo "#include <stddef.h>" | nix-shell -p llvmPackages_9.clang-unwrapped --run "clang -E -"
```
which works on nixpkgs 20.09, but errors out on 21.05 and there doesn't seem to be a nice way to fix it.

Cc @thefloweringash
