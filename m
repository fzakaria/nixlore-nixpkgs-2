From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 12:54:53 +0000
Message-ID: <151909.rc775006877@nixpkgs.nixlore.dev>
In-Reply-To: <151909.rc774887826@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.rc774887826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r775006877
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -1,90 +1,280 @@
> [...]
> +      "--config=mkl_open_source_only"
> +    ];
> +
> +    fetchAttrs = {
> +      sha256 = if cudaSupport then
> +        "0zzlwk25wsn6d0514hks7q1zcl6iybvpyrafsdgk7ykbays51l8c"
> +      else
> +        "1j94wxfx4cnql10cplykh7x0xpsp1jvg7275g5haryfxi7qkr2wg";

Reformatted, thanks for the tip RE: `nixpkgs-fmt`!

RE: hashes - despite some dependencies coming from Nix, others are still fetched by Bazel. This happens in the separate 'fetch' phase and the resulting dependencies are provided as one of the inputs to the build phase. The hashes represent these fetched dependencies.
