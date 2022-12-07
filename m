From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Wed, 07 Dec 2022 15:28:11 +0000
Message-ID: <204626.rc1042350721@nixpkgs.nixlore.dev>
In-Reply-To: <204626.rc1040268810@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.rc1040268810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1042350721
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -670,3 +670,18 @@ stdenv.mkDerivation {
> [...]
> +### Import From Derivation {#ssec-import-from-derivation}
> +
> +Import From Derivation (IFD) is disallowed in Nixpkgs for performance reasons:
> +[Hydra] evaluates the entire package set, and sequential builds during evalation would increase evaluation times to become impractical.
> +
> +[Hydra]: https://github.com/NixOS/hydra
> +
> +Import From Derivation can be worked around in some cases by checking light-weight intermediate build results, such as files containing dependency information, into version control and using them like regular sources.

I think this obscures more than the original wording.

How about that:

```suggestion
Import From Derivation can be worked around in some cases by checking generated intermediate files into version control and reading those like regular sources instead.
```
