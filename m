From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Fri, 16 Oct 2020 14:34:58 +0000
Message-ID: <99132.rc506491532@nixpkgs.nixlore.dev>
In-Reply-To: <99132.patch.4b54aedee5e0@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev> <99132.patch.4b54aedee5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#discussion_r506491532
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -463,11 +463,19 @@ rec {
> [...]
> +      # Returns the new set of visited type names
> +      recursiveWarn = visited: type:
> +        let
> +          maybeWarn = res:
> +            if type.deprecationMessage == null then res
> +            else warn "The type `types.${type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${type.deprecationMessage}" res;
> +        in
> +          if visited ? ${type.name} then visited

Oh, so the check is just done over the name of the type, since deprecation is once per “class” of the type, not of the actual value of the type (which might contain subtypes).

This will not work if two types should ever share the same name, but is probably good enough for this check.

Maybe a comment that states this assumption/restriction is in order.
