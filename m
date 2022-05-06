From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `testers`: docs and move
Date: Fri, 06 May 2022 20:43:42 +0000
Message-ID: <171647.rc867204834@nixpkgs.nixlore.dev>
In-Reply-To: <171647.rc867080456@nixpkgs.nixlore.dev>
References: <171647@nixpkgs.nixlore.dev> <171647.rc867080456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171647#discussion_r867204834
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/testers.chapter.md b/doc/builders/testers.chapter.md
> @@ -80,3 +80,49 @@ tests.fetchgit = invalidateFetcherByDrvHash fetchgit {
> [...]
> +
> +### Result
> +
> +A derivation that runs the VM test.
> +
> +Notable attributes:
> +
> + * `nodes`: the evaluated NixOS configurations. Useful for debugging and exploring the configuration.

I guess that change didn't invalidate the spirit of this doc. Did you have a specific reason to change it, or was it for implementation simplicity?

I think we could change it back when making the tests more flexible as I've proposed in #171396. The qemu package will be configurable, so if you want to apply it to another qemu, you can do so by defining the option value instead. I'm leaning towards leaving this as is for the time being.
