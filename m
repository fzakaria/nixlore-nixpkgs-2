From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:31:43 +0000
Message-ID: <205190.rc1044310682@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044310682
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +
> +This document documents why the `lib.path` library is designed the way it is.
> +
> +The purpose of this library is to process paths. It does not read files from the filesystem.
> +It exists to support the native Nix path value type with extra functionality.
> +
> +Since the path value type implicitly imports paths from the "eval-time system" into the store,
> +this library explicitly doesn't support build-time or run-time paths, including paths to derivations.

I'm not sure what this sentence means.

>  the path value type implicitly imports paths from the "eval-time system" into the store

Do you mean this section in the [Nix manual on paths](https://nixos.org/manual/nix/unstable/language/values.html#type-path)?

> When a path appears in an antiquotation, and is thus coerced into a string, the path is first copied into the Nix store and the resulting string is the Nix store path. For instance `"${./foo.txt}"` will cause `foo.txt` in the current directory to be copied into the Nix store and result in the string `"/nix/store/<hash>-foo.txt"`.

What are "build-time or run-time paths, including paths to derivations"? And exactly is it supposed to mean that the library doesn't support them?

Maybe we can just remove that part? I think the important point is that the library is pure and does not trigger copying.
