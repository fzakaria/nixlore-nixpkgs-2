From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Fri, 17 Jun 2022 00:34:56 +0000
Message-ID: <177358.rc899662461@nixpkgs.nixlore.dev>
In-Reply-To: <177358.patch.29016c67a5e3@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.patch.29016c67a5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r899662461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -1,54 +1,80 @@
> [...]
> +    types-pyyaml
> +    types-requests
>    ];
>  
> +  postPatch = ''
> +    # this is a patched release that we include via packageOverrides above
> +    substituteInPlace setup.cfg \
> +      --replace " @ https://github.com/gilesknap/google-auth-library-python-oauthlib/archive/refs/tags/v0.5.2b1.zip" ""

What happens if we don't do this?
