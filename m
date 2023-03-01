From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Wed, 01 Mar 2023 22:00:45 +0000
Message-ID: <217243.rc1122342254@nixpkgs.nixlore.dev>
In-Reply-To: <217243.rc1121164081@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.rc1121164081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1122342254
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -98,4 +98,7 @@ in
>        # `lazyDerivation` caller knew a shortcut, be taken from there.
>        meta = args.meta or checked.meta;
>      } // passthru;
> +
> +  inspectMkDerivationArgs = drv:
> +    (drv.overrideAttrs (o: { passthru.__inspectArgs = o; })).__inspectArgs;

Not needed anymore, since we have `internals`. I don't think the extracted function would generalize particularly well, and I think we're trying to move away from layers of functions anyway. It's an interesting idea though and something like this could be helpful for `pkg.internals` as well, but we'll be free to change those values as we please anyway. That's kind of the point :)
