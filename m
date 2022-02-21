From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Mon, 21 Feb 2022 00:24:05 +0000
Message-ID: <156413.rc810709751@nixpkgs.nixlore.dev>
In-Reply-To: <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r810709751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -14,13 +14,42 @@
> [...]
> +
> +# Python used for KLEE tests.
> +, kleePython ? python3.withPackages (ps: with ps; [ tabulate ])
> +
> +# The klee-uclibc derivation.
> +, kleeuClibc ? callPackage ./klee-uclibc.nix {
> +    inherit kleeClang kleeLLVM kleePython extraKleeuClibcConfig debugRuntime runtimeAsserts;
> +  }

Not a fan of those. It would be nicer to have them in top-level.nix or just use the default package inputs.
