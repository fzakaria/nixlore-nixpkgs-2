From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Fri, 19 May 2023 21:36:53 +0000
Message-ID: <217243.rc1199425386@nixpkgs.nixlore.dev>
In-Reply-To: <217243.rc1156287558@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.rc1156287558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1199425386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/salve-mundi.nix b/pkgs/applications/misc/hello/salve-mundi.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +    restore-default-greeting = callPackage ./test.nix {
> +      hello = finalAttrs.finalPackage.overrideAttrs (o: {
> +        passthru = o.passthru // {
> +          greeting = null;
> +        };
> +      });
> +    };

That is a good point. It could come across as elitist, especially in this context now that I think about it more.
Something like Esperanto would be nicer, or Lojban, or Tolkien's Elvish. Or maybe it should just be `hello_with_bells_and_whistles`, although I don't know if `_` for variations should be followed by snake case or camelCase.
Why is this hard...

May the first confirmation win:
 - `suilad-ambar`: is this a correct Elvish package name?
 - `coi-munje`: is this a correct Lojban package name?

I don't like the Esperanto version because it's basically Romance language vocabulary. Nothing wrong with that, but if it's not going to be English, I don't want to bias it. Sue me. ;)
