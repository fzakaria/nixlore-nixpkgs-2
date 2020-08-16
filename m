From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 11:14:13 +0000
Message-ID: <95569.c674513537@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#issuecomment-674513537
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any derivation you will have typically more than one wrapper that needs to be created. Each of these wrappers may need a different instruction.

I understand. But still, even with different environment and args to different executables, it's all about constructing the right `buildCommand` - You can instruct what wrapping do be done either via Nix, before `buildCommand` is evaluated, or you can do that with `makeBinWrapper` at the `buildCommand` itself.

> Declarative wrappers is a separate part that is further on top, which eventually leads to the JSON instruction describing all wrappers to be build.

Indeed, in it's current design, this PR shouldn't necessarily relate or depend upon declarative wrappers and this fact might help it reach reception easier, especially due to having the same interface as `makeWrapper` which is already well known. But, I still think a Nix builder constructing a proper `buildCommand` is better, although such builder's usage might intimidate casual contributors, due to the lack of Nix programming experience in the community.
