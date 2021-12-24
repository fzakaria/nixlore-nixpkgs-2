From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 06:01:31 +0000
Message-ID: <151909.rc774886789@nixpkgs.nixlore.dev>
In-Reply-To: <151909.patch.2222081b7537@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.patch.2222081b7537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r774886789
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -1,90 +1,280 @@
> [...]
> +      binutils.bintools # for ar, dwp, nm, objcopy, objdump, strip
> +    ];
> +  };
> +
> +  bazel-build = buildBazelPackage {
> +    name = "bazel-build-${pname}-${version}";
> +
> +    bazel = bazel_3;

Why not `bazel_4`?
