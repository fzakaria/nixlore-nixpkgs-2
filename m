From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 13:50:21 +0000
Message-ID: <175649.rc1044472487@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc1044218036@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc1044218036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1044472487
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -990,6 +990,22 @@ Convenience function for `makeWrapper` that replaces `<\executable\>` with a wra
> 
>  If you will apply it multiple times, it will overwrite the wrapper file and you will end up with double wrapping, which should be avoided.
> 
> +### `prependToVar` \<variableToPrependTo\> \<elements\> {#fun-prependToVar}
> +
> +Prepends elements to a variable. For example:

> , separated by spaces.

I don't think this is right. They're supposed to be separate arguments.
Space separation is an implementation detail of the bash syntax, which is lower level than what we should discuss here, to avoid confusion.
For context, it is also not a complete description, because newlines are also valid argument separators:

```
prependToVar buildInputs \
  foo \
  bar
```

But enough about that.

```suggestion
Prepend elements to an array variable.

Example:
```

(or does it not have to be an array at first?)
