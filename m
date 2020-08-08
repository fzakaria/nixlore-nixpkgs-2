From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhugetlbfs: init at 2.22
Date: Sat, 08 Aug 2020 08:32:12 +0000
Message-ID: <93888.rc467393185@nixpkgs.nixlore.dev>
In-Reply-To: <93888.rc460501759@nixpkgs.nixlore.dev>
References: <93888@nixpkgs.nixlore.dev> <93888.rc460501759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93888#discussion_r467393185
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "DOCDIR=$(doc)/share/doc/libhugetlbfs"
> +  ] ++ map (n: "MANDIR${n}=$(man)/share/man/man${n}")
> +    (lib.genList (n: toString (n + 1)) 8);
> +
> +  buildPhase = ''
> +    # Default target builds tests as well, and the tests want a static
> +    # libc.
> +    make libs tools $makeFlags

Weird that there’s no `buildTargets`, defaulting to `[]`…
