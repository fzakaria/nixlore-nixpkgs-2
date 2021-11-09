From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Tue, 09 Nov 2021 14:59:01 +0000
Message-ID: <136921.rc745699824@nixpkgs.nixlore.dev>
In-Reply-To: <136921.rc745485059@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.rc745485059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r745699824
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +  patches = [
> +    ./staging-command-line-0.98-pre.patch
> +    ./workdir-0.98-pre.patch
> +    ./adjust-paths-in-unit-tests.patch
> +  ];
> +
> +  nativeBuildInputs = [ git makeWrapper curl unzip wrapLocalFactor ];

It is there to make configure happy. I refrained from patching out the test for curl, because I build the package in a way that never tries to use curl, anyway.
