From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:17:15 +0000
Message-ID: <205190.rc1046399192@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1214354770@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1214354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046399192
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.md b/lib/path.md
> @@ -0,0 +1,196 @@
> [...]
> +
> +[filesystem paths]: https://en.m.wikipedia.org/wiki/Path_(computing)
> +[path value type]: https://nixos.org/manual/nix/stable/language/values.html#type-path
> +
> +As an extension of the path value type, it inherits the same use case intensions and limitations:
> +- Only use the path value type for paths accessed at Nix evaluation time, such as the local project source.
> +- Path value types cannot point to derivations, so they are unfit to represent dependencies.
> +- Path value types implicitly import the path into the Nix store when interpolated, so they are dangerous to use for paths only intended to be accessed at build- or run-time, as you risk importing the path from the evaluation system instead.

```suggestion
As an extension of the path value type, it inherits the same intended use cases and limitations:
- Only use paths to access files at evaluation time, such as the local project source.
- Paths cannot point to derivations, so they are unfit to represent dependencies.
- A path implicitly imports the referenced files into the Nix store when interpolated to a string. Therefore paths are not suitable to access files at build- or run-time, as you risk importing the path from the evaluation system instead.
```
