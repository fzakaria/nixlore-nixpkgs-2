From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 17 Feb 2022 19:03:30 +0000
Message-ID: <160489.rc809375031@nixpkgs.nixlore.dev>
In-Reply-To: <160489.patch.665344f14839@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev> <160489.patch.665344f14839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#discussion_r809375031
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -63,6 +63,15 @@ merging is handled.
> [...]
> +`types.raw`
> +
> +:   A type that accepts exactly a single arbitrary value. This type is
> +    recommended for options whose only value is defined by the same module
> +    as the option, because its structure is known ahead-of time and doesn't
> +    need to be typechecked internally. Especially useful for values where
> +    type checking would be too expensive, or where type checking is handled
> +    in another way.

I think what's important is that 
 - it doesn't merge or check
 - it does apply priorities
 - it should be used if and only if merging and checking are not desirable

"Especially useful" and "recommended" are a bit too encouraging for something that should be applied with attention.
