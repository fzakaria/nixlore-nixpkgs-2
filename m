From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 18 Jan 2023 18:48:49 +0000
Message-ID: <210423.rc1073944345@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069319503@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069319503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1073944345
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +        if path == dirOf path then { root = path; inherit components; }
> +        else go ([ (baseNameOf path) ] ++ components) (dirOf path);
> +    in go [];
> +
>  in /* No rec! Add dependencies on this file at the top. */ {
>  
> +  /*
> +  Whether the second path is a descendant of the first path, or equal to it.

> Yes, one can discard the namespace prefix on import, but you'd have to do it deliberately in each file if you follow best practices.

The thing is, people aren't following best practices! In the grand scheme of things, what we do here is highly irregular, no third party takes that much care writing their code.

In particular, the (arguably anti-)pattern of using `with lib;` is all over the place. If both `lib.path.hasPrefix` and `lib.hasPrefix` exist, better make sure to never forget the `path.` prefix, otherwise you'll get wrong results like the one I showed. And this is even more likely to happen because traditionally everything has been re-exported from `lib.*`, meaning people may assume that `lib.path.hasPrefix` also follows that, and sure enough `lib.hasPrefix` exists but is completely different.

Because of that I don't think we can "just" have `lib.path.hasPrefix` be a thing. The only reasonably thing that I can see working is to deprecate support for passing paths to `lib.strings.hasPrefix`.

Additionally we could also deprecate `lib.hasPrefix` and require people to use `lib.strings.hasPrefix` instead, but this would break _a lot_ of code so I'd rather not unless/until we're sure that these `lib.*` are truly a bad idea.
