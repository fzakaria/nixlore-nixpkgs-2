From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 01:40:30 +0000
Message-ID: <222981.rc1230324438@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230324438
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +        else
> +          rootPathType;
> +    in
> +    _create root tree;
> +
> +  # Coerce a value to a fileset
> +  # Type: String -> String -> Any -> <fileset>
> +  _coerce = function: context: value:

This is one of those places where monads would save the day. Passing error tracing information as arguments is really ugly. There must be a better way.

What if we did the Go thing with `{ value, error }` and check `result.error != null`? It's also ugly, but not *that* ugly, and seems manageable considering what the call sites look like currently.
