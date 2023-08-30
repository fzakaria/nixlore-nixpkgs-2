From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Wed, 30 Aug 2023 11:22:52 +0000
Message-ID: <248220.rc1310116456@nixpkgs.nixlore.dev>
In-Reply-To: <248220.rc1297140930@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.rc1297140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1310116456
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -53,42 +53,96 @@ rec {
>        else converge f x';
>  
>    /*
> -    Modify the contents of an explicitly recursive attribute set in a way that
> -    honors `self`-references. This is accomplished with a function
> +    `extends overlay f` applies the overlay `overlay` to the fixed-point function `f` to get a new fixed-point function.

> but then it should also contain a sample overlay.

I've assumed that the overlay "type" is described elsewhere. That was probably wrong (?) and we should have a separate section explaining what an overlay is, because most people who need to know about overlays just need to write and understand them, but don't need to call `extends`.

We can leave out those details here because exactly how it's wired just follows from the definition of an overlay, and we don't have to refer to the parameters here. (Although *maybe* it's worth describing some equalities, but then that could all be done in its own section. This amount of detail is just not necessary at the start of the description; as you can see almost everything can be said with just `f`, `overlay` and `self`.)

> enough just to skip that and go right to the next part.

Not sure what you mean. Skip introducing names, and assume people read the source? The source doesn't come with these docs as they are extracted, so we can't do that, and nor should we.
