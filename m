From: "GrafBlutwurst" <GrafBlutwurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lazy evaluation of types of `listOf oneOf` causes option missing errors when inner types are submodules
Date: Wed, 09 Feb 2022 08:46:56 +0000
Message-ID: <158503.c1033504863@nixpkgs.nixlore.dev>
In-Reply-To: <158503@nixpkgs.nixlore.dev>
References: <158503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158503#issuecomment-1033504863
X-GitHub-Login: GrafBlutwurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually stumbled across the same thing yesterday and I think I figured out what the underlying issue is see:

https://discourse.nixos.org/t/problems-with-types-oneof-and-submodules/15197/2?u=grafblutwurst

TL;DR The `merge` function in `oneOf`/`either` checks if all values in the passed `defs` are of the left type parameter or the right one. But `check` on submodule only uses `builtins.isAttr` (and a couple othere ones). This causes eithers `merge` to always pick the left type parameter if you have two submodules in the type parameters and thus breaking.

Note that my solution at the end is extremely hacky and probably a bad idea, but it was the easiest way i could think off to fix it for what i'm working on right now.
