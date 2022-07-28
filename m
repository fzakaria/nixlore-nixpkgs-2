From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 23:04:18 +0000
Message-ID: <176557.rc932742606@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932742606
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
> @@ -0,0 +1,248 @@
> [...]
> +        '';
> +      };
> +      choice = mkOption {
> +        type = types.lazyAttrsOf (types.submodule (choiceModule decision.name extendModules));
> +        description = ''
> +          A attribute set where each attribute name corresponds to a choice; a single outcome of the decision.
> +
> +          When you define `matrix.foo.choice.bar`, the (new) module argument `foo` will be set to `bar` in a reinstantiation of the test configuration that produces the final test.

I don't unterstand this. How does `foo` become a (new - what does it mean to be new here?) argument? Can you show an example?
