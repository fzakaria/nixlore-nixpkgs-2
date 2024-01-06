From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 06 Jan 2024 10:32:41 +0000
Message-ID: <234651.rc1443686954@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1443686954
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> [...]
> +    preferLocalBuild
> +    allowSubstitute
> +    ;
> +})
> +```
> +:::
> +
> +Should there be a need to modify the result derivation, `lib.customisation.extendMkDerivationModified` additionally takes a derivation modification function as the first argument. See the definition of `buildPythonModule`/`buildPythonApplication` in `pkgs/development/interpreters/python/mk-python-derivation.nix` for practical use cases.

```suggestion
In cases where the resulting derivation needs to be mapped with another function, `extendMkDerivationModified f helprt defaults args` applies `f` to `extendMkDerivation helper defaults args`.
Concrete usecases include `buildPythonModule` and `buildPythonApplication`, defined in `pkgs/development/interpreters/python/mk-python-derivation.nix`.
```

Those two don't use `extendMkDerivationModified` yet, but the sentence still makes sense (they are cases that could use it) and it doesn't make sense IMO to move that one line of documentation to the Python PR.
