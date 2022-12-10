From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Sat, 10 Dec 2022 01:46:38 +0000
Message-ID: <205190.rc1044944599@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044944599
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +          # multiply by two due to the interleaved layout of `parts`
> +          value = elemAt parts ((skipStart + index) * 2);
> +        in
> +
> +        # We don't support ".." components, see ./path-design.md
> +        if value == ".." then
> +          throw "${errorPrefix}: Path string contains contains a `..` component, which is not supported"
> +        # Otherwise just return the part unchanged

While I fully agree that we should discern subpaths from more general relative paths at the top-level interface, I don't think it's a good idea to encode the strictness into the lowest level.

When we discussed this earlier, you correctly said we can start out strict by throwing errors and relax later if needed.

`path.subpath.normalise` would only differ from a `path.relative.normalise` by erroring on `..` components. Is anything speaking against this:
- keep it generic. let `splitRelative` keep the `..` components (don't call it `splitSubpath`, because it does the same thing for both modulo throwing)
- keep it strict for now and let `path.relative.normalise` error if the components contain `..`:

  ```nix
  assert (any (x: x == "..") components); joinRelative components
  ```
 
  this is one full list iteration slower, but allows relaxing the `..` condition by changing one line.
-  keep it `joinRelative` as there is no special behavior for subpaths

We could even go as far as not throwing on `..` in `normalise`, and instead doing the split/check/join in `path.append` to make clear we only support unsurprising behavior at that point. In terms of migration paths there shouldn't be any difference. 

In any case that would simplify the code and make it easier to evolve.
