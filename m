From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Sun, 29 Nov 2020 13:23:00 +0000
Message-ID: <105151.c735393519@nixpkgs.nixlore.dev>
In-Reply-To: <105151@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#issuecomment-735393519
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rebased with these three changes:
> 
> * fixed conflict with latest master (minecraft package was changed in master)
> * minecraft was missing a `desktopItems = [ desktopItem ];`
> * jd-gui was missing a `desktopItems = [ desktopItem ];`

@petabyteboy  Thanks for fixing this.

> Besides the comment above, can you perhaps find a way to share some code with the old `makeDesktopItem`? (Or explain why do that is no good?)

There is nothing wrong with `makeDesktopItem` and all packages, besides the ones mentioned above, use it correctly by copying or linking the produced output. It's the usage of the `.buildCommand` attribute, which is the input of the `makeDesktopItem` derivation, as a shell input of another derivation (which now lacks the required `nativeBuildInputs`).

This should have never been allowed in the first place. (Question to self: Why are the inputs to `derivation(...)` available on the output?)

As (hopefully) all the bad uses of `makeDesktopItem` are now removed from nixpkgs, I don't see a reason to document exactly this usage, since all other examples in nixpkgs that people can use yield a correct result.

Documenting the hook in general might be a good idea.
