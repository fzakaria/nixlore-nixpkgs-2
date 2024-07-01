From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Improve overlays section
Date: Mon, 01 Jul 2024 16:40:49 +0000
Message-ID: <255132.rc1661304807@nixpkgs.nixlore.dev>
In-Reply-To: <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
References: <255132@nixpkgs.nixlore.dev> <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255132#discussion_r1661304807
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -1,69 +1,166 @@
> [...]
> +  };
> +  rr = super.callPackage ./pkgs/rr {
> +    stdenv = self.stdenv_32bit;
> +  };
> +}
> +```
> -The list of overlays can be passed explicitly when importing nixpkgs, for example `import <nixpkgs> { overlays = [ overlay1 overlay2 ]; }`.
> +The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay. For example, all the dependencies of `rr` in the example above come from `self`, as well as the overridden dependencies used in the `boost` override.

```suggestion
The first argument (`final`) corresponds to the final package set after all overlays have been applied. You should use this set for the dependencies of all packages specified in your overlay. For example, all the dependencies of `rr` in the example above come from `final`, as well as the overridden dependencies used in the `boost` override.
```
