From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Tue, 05 Mar 2024 17:52:06 +0000
Message-ID: <158781.rc1513257191@nixpkgs.nixlore.dev>
In-Reply-To: <158781.rc809353383@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev> <158781.rc809353383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#discussion_r1513257191
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -110,4 +110,94 @@ rec {
> [...]
> +    Creates an overridable attrset with encapsulation.
> +
> +    This is like `makeExtensible`, but only the `public` attribute of the fixed
> +    point is returned.
> +
> +    Synopsis:
> +
> +        r = encapsulate (final@{extend, ...}: {

Indeed your comment seems to be about the same kind of problem.

I think I was setting the bar too high when I started this thread. What's the alternative? Add an extra parameter?
Reserving a name in the attrset of protected attributes is not pretty, but gets the job done quite well, without burdening the user with extra syntax.

The extra parameter will cause it to look like this:

```nix
lib.encapsulate (extend: this: {
  # ...
  public.withSomething = s: extend (extend: this: super: {
    something = s;
  });
});
```

Doesn't seem like a usability improvement, especially if you're not actually going to use `extend`.

`this.extend` seems better now, even if it means that users can't use that name.
That's probably for the best though, because we should having too many overriding mechanisms. If they do need to use that name, the problem is that they have one too many overriding mechanisms.
