From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] lib.systems.parse: remove now-unnecessary windows hackery
Date: Sat, 19 Aug 2023 01:31:25 +0000
Message-ID: <249090.rc1298984415@nixpkgs.nixlore.dev>
In-Reply-To: <249090.rc1295359969@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev> <249090.rc1295359969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090#discussion_r1298984415
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    # start with the lists of known possibilities for each field
> +    (_: with lib.systems.parse; {
> +      cpu    = cpuTypes;
> +      vendor = vendors;
> +      kernel = kernels;
> +      abi    = abis;
> +    })

> OK yes I agree this is better than going off `examples.nix`!

Which is now ready for deprecation and removal:

- https://github.com/NixOS/nixpkgs/pull/250073
