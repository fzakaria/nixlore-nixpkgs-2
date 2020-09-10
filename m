From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers/build: skip packages that don't evaluate
Date: Thu, 10 Sep 2020 09:35:06 +0000
Message-ID: <97647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97647
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation
`build.nix` fails when it selects packages that have disabled Python pkgs (like with `disabled = !isPy3k;`) as dependencies.

#### Example
```
nix-build --show-trace  maintainers/scripts/build.nix --argstr maintainer earvstedt
# Output
error: ... while evaluating ... 'python2.7-djangoql-0.14.0'
...
Django-2.2.15 not supported for interpreter python2.7
```
Explanation:
`python27Packages.djangoql` is not `disabled` but has the `disabled` Py3k-only dependency `django`.

#### Discussion
To check which pkgs should be built, `build.nix` only evaluates the `meta.maintainers` attribute of each pkg.
If the maintainer doesn't match or if evaluation of `meta.maintainers` fails, the package is skipped.
When a pkg is selected to be built but one of its dependencies is disabled the build fails.

The workaround to skip all packages whose closure doesn't evaluate is not ideal as this may ignore actual package defects.
But most of these potential eval failures should already get caught by `ofborg` before merging.

This is relevant for ZHF: #97479 

I'll add a backport in case this PR gets merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97647
base-commit: a4a1c016a332c270924f7901a2cb10f97034645c
