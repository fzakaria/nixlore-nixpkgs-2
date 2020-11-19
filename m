From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Thu, 19 Nov 2020 23:46:10 +0000
Message-ID: <102962.c730707829@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-730707829
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW: Perhaps it would make sense to switch from `symlinkJoin` to `buildEnv`?

Sometimes.

> not always desired

It's a rather big change. I don't think either method is strictly better than the other. It really comes down to how users want to build their images. `symlinkJoin` is perfect if you want to put files in certain places without a lot of fuss, or if you don't know in advance which paths may need to be copied. `buildEnv` is great if your programs are nicely self-contained and don't require/suggest any specific filesystem layout.

Instead of trying to cram these choices into dockerTools, we could encourage users to take control of the merging implementation, even deprecate the implicit merging of these derivation lists.
Doing so will make it immediately clear at the call site which merging solution was picked and how it can be changed.
By updating the examples this is not a regression in (new) user experience but an improvement (currently merging is even undocumented). Deprecation doesn't provide call locations, so we might jump to removal of the implicit mergin with an error message that suggest `symlinkJoin`. At least the call trace will show the call site to be fixed.

Perhaps superfluously, images themselves don't support merging, so we don't need it for that either. Layers kind-of do but not really. They combine by being overlaid, but aren't treated as a single layer after being overlaid. The Docker interface just doesn't behave like that, so something emulating layer squashing isn't a great default either, even if it wasn't silently breaking.

So let's remove the implicit merging. Composition of focused functions is good.
