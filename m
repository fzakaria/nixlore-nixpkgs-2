From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Tue, 15 Mar 2022 23:11:22 +0000
Message-ID: <156413.rc827488878@nixpkgs.nixlore.dev>
In-Reply-To: <156413.rc810709751@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.rc810709751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r827488878
X-GitHub-Login: numinit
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

I went ahead and used the normal inputs and moved any changes I had to make to the let block.
