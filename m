From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonImportsCheckHook: restrict to propagated build inputs
Date: Wed, 27 Sep 2023 10:06:01 +0000
Message-ID: <257527.rc1338376376@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527#discussion_r1338376376
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,6 +1272,10 @@ where `buildPythonPath` determines `program_PATH` and `program_PYTHONPATH`. The
>  This also helps checking whether the package assumes dependencies such as
>  `setuptools` at runtime, which is commonly not listed.
>  
> +If your package does not propagate all needed dependencies _(e.g. it has
> +`passthru.optional-dependencies`)_ consider using the relaxed check

How is this meant to function? For imports to succeed those optional dependencies will have to be added to the build inputs. The passthru does not go to the derivation so it can't be aware of it. Optional dependencies *should not* be in `*buildInputs`.
