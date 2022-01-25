From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Tue, 25 Jan 2022 17:28:27 +0000
Message-ID: <156188.rc791957172@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790328423@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r791957172
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -22,9 +23,16 @@
> [...]
> +  wtforms2 = wtforms.overridePythonAttrs (old: rec {
> +    version = "2.3.3";
> +    src = old.src.override {
> +      inherit version;
> +      sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
> +    };
> +    doCheck = false;
> +  });

> yes for python modules (as opposed to leaf packages) it's not possible to override their dependencies

That's really not true? It causes build failures if conflicting versions are pulled into a single closure from multiple indirect dependencies, but that's a very solvable problem and a far cry from "not possible". Though to be fair, it does become a little painful if the dependency isn't particularly transient and is commonly found in other dependencies (or even dependent packages themselves).

Yes, the python story in nixpkgs sucks for a number of reasons, but I don't really think that's a good reason to avoid fixing things where we can..? A working package with minor caveats to be aware of still beats an entirely broken one.

> It will cause issues which will be hard to debug.

For anyone dealing with writing python derivations, I'd expect them to already be used to seeing the "multiple versions of X found" error tbh, so I'd argue that "hard to debug" isn't really true. It's a pretty self-explanatory error message, and so you reach for `nix why-depends` to pinpoint exactly what the problem is, no?

> But to include pgadmin4 to nixpkgs, the package needs the new version of wtforms

It would honestly have made more sense to just override `wtforms` locally in the pgadmin4 derivation. AFAICT it's primarily a program (which makes it a "leaf package" @symphorien is referring to above), so doing so is unlikely to cause issues or conflicts in most closures.

> Would it help, if we add the version bump of WTForms as an extra package wtforms3

Though it would make it easier for packages to choose their version, there isn't much precedent in nixpkgs for doing this, which is why [a lazy approach to this was removed from this PR](https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790173894)
