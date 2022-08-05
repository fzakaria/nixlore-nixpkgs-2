From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 05 Aug 2022 10:51:31 +0000
Message-ID: <176557.rc938696489@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc934228091@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc934228091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r938696489
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -417,3 +478,183 @@ import ./make-test-python.nix
> [...]
> +  recurseForDerivations = true;
> +  # …
> +}
> +```
> +
> +It has picked up on the `matrix` and only returns the derivations constructed for each choice.
> +
> +`runTest` works by invoking the module system to lazily produce all option values, and then extracts the relevant values from it.

I want to stress here that some option values go unused because of laziness and how the matrix module works.
"for each test configuration" seems implied and does not describe how the code works, even if it's somewhat true at a high level.
