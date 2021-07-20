From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neo4j error: compgen not found
Date: Tue, 20 Jul 2021 06:39:31 +0000
Message-ID: <130112.c883126072@nixpkgs.nixlore.dev>
In-Reply-To: <130112@nixpkgs.nixlore.dev>
References: <130112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130112#issuecomment-883126072
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-enterprise-` leads me to believe that it doesn't apply to the variant we're packaging. So patching out those lines may be an option.

> rewritten using `derivation` instead of `mkDerivation`

`stdenv` does so much that I wouldn't want to forego it. It's easier to change the relevant bits to run in a `bashInteractive` subshell. Another option is to add to `nativeBuildInputs` a "wrapper" for `compgen` using `bashInteractive` in the shebang.
