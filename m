From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 08 Feb 2023 00:31:26 +0000
Message-ID: <194345.rc1099475491@nixpkgs.nixlore.dev>
In-Reply-To: <194345.patch.700e6e588e94@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.patch.700e6e588e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1099475491
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +```shellSession
> +nix-build -E 'with import <nixpkgs> {}; mkBinaryCache { rootPaths = [hello]; }'
> +```
> +
> +```shellSession
> +/nix/store/cc0562q828rnjqjyfj23d5q162gb424g-binary-cache
> +```

````suggestion
```
/nix/store/cc0562q828rnjqjyfj23d5q162gb424g-binary-cache
```
````

That would be plain output, right? There is no consensus yet whether to format shell sessions as input output pairs as I proposed in the past, or continue relying on parsers for markup and prefixing the input lines with shell prompts. My preferred way, because it is the most readable in source and rendered representation, and also easiest to write:

````suggestion
    /nix/store/cc0562q828rnjqjyfj23d5q162gb424g-binary-cache
````
