From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Mon, 24 Jun 2024 21:58:09 +0000
Message-ID: <258246.c2187479895@nixpkgs.nixlore.dev>
In-Reply-To: <258246@nixpkgs.nixlore.dev>
References: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-2187479895
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for simple packages, a stopgap fix is to use `toPythonModule (stdenv.mkDerivation (finalAttrs: { ... }))`. you'll have to add the [appropriate setup hooks](https://github.com/NixOS/nixpkgs/blob/771302c608e5c87cfbb1f05847509cd3b3136fdc/doc/languages-frameworks/python.section.md#setup-hooks-setup-hooks) to `native{Build,Check}Inputs` which `buildPythonPackage` would ordinarily takes care of though.

not the best ergonomics, but if you _need_ it, at least it is possible.
