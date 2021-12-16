From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check module system example syntax
Date: Thu, 16 Dec 2021 18:13:28 +0000
Message-ID: <141103.c996060474@nixpkgs.nixlore.dev>
In-Reply-To: <141103@nixpkgs.nixlore.dev>
References: <141103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141103#issuecomment-996060474
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also check for unneeded `literalExpression`s, of which there are many in nixpkgs, like [here](https://github.com/NixOS/nixpkgs/blob/a2e281f5770247855b85d70c43454ba5bff34613/nixos/modules/config/sysctl.nix#L25).
A `literalExpression` is unneeded if its content is already a fully evaluated value literal.
Moving its content from a string to a Nix expression makes it easier to work with it in editors (syntax highlighting, syntax-sensitive navigation, auto formatting).
