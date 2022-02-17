From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 18:48:00 +0000
Message-ID: <157056.c1043296408@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1043296408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The type `lazyAttrsOf unspecified` for `nixpkgs.lib` is the most precise I could make it. With `attrsOf` we get warnings from trying to evaluate deprecated attributes, and with `anything` instead of `unspecified` there's a weird infinite recursion.
> 
> I believe with #160489, `types.raw` would be an appropriate type, or `types.lazyAttrsOf types.raw` if you want to make sure it's at least an attribute set

It should be `unique`, to avoid combining methods of composition that do not interact well.

    unique
      { message = "`lib` is not suitable for plain attrset merging, as it does not interact well with the `extend` function. Any fixes to `lib` should be applied by invoking `extend` on the original `lib` value."; }
      (lazyAttrsOf raw)
