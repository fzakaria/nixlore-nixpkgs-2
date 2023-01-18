From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 18 Jan 2023 09:10:59 +0000
Message-ID: <210423.rc1073272011@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069318065@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069318065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1073272011
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
>      # An empty string is not a valid relative path, so we need to return a `.` when we have no components
>      (if components == [] then "." else concatStringsSep "/" components);
>  
> +  # Takes a Nix path value and deconstructs it into:
> +  # - root: The filesystem root of the path, generally `/`
> +  # - components: All the path components of the path

Alright, the word itself has some degree of freedom within reasonable proximity to the intended meaning. It could as well be part, item, node, piece, whatever. It should stay close to what's in common use though, therefore component and segment are valid candidates.

I don't think use of a term in context of Unix paths vs. URIs is a meaningful distinction, they describe the same concept from slightly different angles, and therefore in consider it a weak argument.

A stronger argument would be about what the word originally means, and if two words fit the meaning equally well, which one is easier to write and pronounce.

And then, indeed since [segment](https://en.m.wiktionary.org/wiki/segment) *also* refers to a "piece cut out or off" (which could be any subsequence of the items comprising a path) it's less suitable than [component](https://en.m.wiktionary.org/wiki/component), which refers to the things that are "put together" to make the whole.
