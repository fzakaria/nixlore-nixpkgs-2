From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Mon, 21 Feb 2022 02:35:53 +0000
Message-ID: <156413.rc810739706@nixpkgs.nixlore.dev>
In-Reply-To: <156413.rc810710066@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.rc810710066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r810739706
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
> @@ -0,0 +1,91 @@
> [...]
> +    kleeClang
> +    kleeLLVM
> +    kleePython
> +    which
> +  ];
> +
> +  # No need - this is a bitcode build.
> +  hardeningDisable = [ "all" ];

klee-uclibc is a bitcode only build. I don't think hardening is really necessary since it's symbolically executed and would just slow things down.
