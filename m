From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Wed, 05 May 2021 16:50:26 +0000
Message-ID: <99132.rc626736128@nixpkgs.nixlore.dev>
In-Reply-To: <99132.patch.4b54aedee5e0@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev> <99132.patch.4b54aedee5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#discussion_r626736128
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -515,11 +515,20 @@ rec {
> [...]
> +      # warns once per type name.
> +      # Returns the new set of visited type names
> +      recursiveWarn = visited: type:
> +        let
> +          maybeWarn = warnIf (type.deprecationMessage != null)
> +            "The type `types.${type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${type.deprecationMessage}";
> +        in
> +          if visited ? ${type.name} then visited

Being strict in `type.name` turns out to be a significant problem, leading to incomprehensible errors when users define their own recursive types.
While this is technically a limitation of `name`, it manifests because of this use of it.
