From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Improve overlays section
Date: Mon, 01 Jul 2024 16:43:53 +0000
Message-ID: <255132.rc1661307665@nixpkgs.nixlore.dev>
In-Reply-To: <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
References: <255132@nixpkgs.nixlore.dev> <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255132#discussion_r1661307665
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -1,69 +1,166 @@
> [...]
> +  };
> +}
> +```
> -The list of overlays can be passed explicitly when importing nixpkgs, for example `import <nixpkgs> { overlays = [ overlay1 overlay2 ]; }`.
> +The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay. For example, all the dependencies of `rr` in the example above come from `self`, as well as the overridden dependencies used in the `boost` override.
> 
> -NOTE: DO NOT USE THIS in nixpkgs. Further overlays can be added by calling the `pkgs.extend` or `pkgs.appendOverlays`, although it is often preferable to avoid these functions, because they recompute the Nixpkgs fixpoint, which is somewhat expensive to do.
> +The second argument (`super`) corresponds to the result of the evaluation of the previous stages of Nixpkgs. It does not contain any of the packages added by the current overlay, nor any of the following overlays. This set should be used either to refer to packages you wish to override, or to access functions defined in Nixpkgs. For example, the original recipe of `boost` in the above example, comes from `super`, as well as the `callPackage` function.

```suggestion
The second argument (`prev`) corresponds to the result of the evaluation of all previous overlays. It does not contain any of the packages added by the current overlay, nor any of the following overlays. This set should be used either to refer to packages you wish to override, to access functions defined in Nixpkgs, or simply if the addition made needs the original unmodified value. For example, the original recipe of `boost` in the above example, comes from `prev`, as well as the `callPackage` function.
```
