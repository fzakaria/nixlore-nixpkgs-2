From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sun, 23 Jan 2022 13:40:59 +0000
Message-ID: <155851.c1019488030@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1019488030
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This could even be used when a certain package depends on some slashy systems, to provide the dependency in an "anonymous" way - without cluttering the original `sbclPackages.cl-postgres`.
>
>Given their "optionality" nature this seems pretty reasonable to me - what do you think?

I think there are completely optional (e.g. tests) things like that that seem indeed just skippable, a few places where there is no circular dependencies involved, and I think one or two loops that I somewhat hate where downstream-useful libraries are locked in a circular between-asd dependency. But we don't handle that currently anyway.
