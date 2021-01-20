From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 10:56:06 +0000
Message-ID: <110060.rc560869594@nixpkgs.nixlore.dev>
In-Reply-To: <110060.rc560733506@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev> <110060.rc560733506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#discussion_r560869594
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.xml b/doc/contributing/coding-conventions.xml
> @@ -178,6 +178,12 @@ args.stdenv.mkDerivation (args // {
>  </programlisting>
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Arguments should be listed in the order they are used, with the

> Whats wrong with alphabetically?
> Sorting alphabetically is easier to automate and in the end it does not matter which way we do it.

This elevates "is it easy to describe, measure, and enforce" far over _actual utility_ of a policy. Lexicographical ordering is the absolute lowest common denominator — the sole utility I _can_ see is that it would group parameters with common prefixes together, but that's a convention we can specify explicitly.

> Especially for more complex nix files it is way easier for me to just search through something sorted alphabetically instead something which seems to be sorted arbitrarily.

If you're interested in viewing things in alphabetic order, it's an editor command away, just like searching by substring. I'm not particularly interested in destroying a more useful semantic ordering in favour of … people who don't want to learn to hit `/` or `Ctrl-F`, as far as I can tell.

It's _their_ loss too, because we're actively destroying a mechanism for making code more skimmable and easier to grok quickly.
