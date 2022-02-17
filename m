From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 17 Feb 2022 18:09:19 +0000
Message-ID: <160489.rc809331951@nixpkgs.nixlore.dev>
In-Reply-To: <160489.patch.665344f14839@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev> <160489.patch.665344f14839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#discussion_r809331951
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
> @@ -92,6 +92,22 @@
> [...]
> +        <term>
> +          <literal>types.raw</literal>
> +        </term>
> +        <listitem>
> +          <para>
> +            A type that accepts exactly a single arbitrary value. This
> +            type is recommended for options whose only value is defined
> +            by the same module as the option, because its structure is

I wouldn't recommend it because it precludes merging.

NixOS is such a powerful system because it lets you reach down into what would otherwise be an abstraction. This advice would fight that ability.

It's only recommendable for `readOnly = true` options.
