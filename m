From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/emacs: fix name when overrideAttrs is used
Date: Wed, 06 Sep 2023 02:15:50 +0000
Message-ID: <253448.c1707548255@nixpkgs.nixlore.dev>
In-Reply-To: <253448@nixpkgs.nixlore.dev>
References: <253448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253448#issuecomment-1707548255
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is ofborg failing?

The final `version` attr is passed to `mkDerivation` by `args` which [does not respect][1] any default values specified with `?`.  So if a package does not specify `version`, there is no `version` attr.  This fact holds with and without this PR.

The reason why the evaluation succeeded for packages without a `version` attr before is that `name = "emacs-${pname}${lib.optionalString (version != null) "-${version}"}"` gets the default value of `version`.

> I don't like that `? null`

Me too.  I have removed it. 

[1]: https://nixos.org/manual/nix/stable/language/constructs#functions
