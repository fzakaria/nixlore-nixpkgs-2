From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 11:16:26 +0000
Message-ID: <138080.rc713838005@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713602030@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713602030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713838005
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -0,0 +1,121 @@
> [...]
> +      extraPostFetch = ''
> +        rm -rf Python-2.7.13 benchmarks metrics py-yajl rfc gold web testdata services demo devtools cpp
> +      '';
> +    };
> +
> +    # TODO: not sure why I'm having to set this for nix-build...
> +    #       can anyone tell if I'm doing something wrong?
> +    SOURCE_DATE_EPOCH = 315532800;

I didn't see anything that goes awry now in a naive check. 

This has been in since before https://github.com/NixOS/nixpkgs/pull/89794 (I'm just reworking it a little here), so I suspect it is vestigial by this point.

I added another commit https://github.com/abathur/nix-py-dev-oil/commit/f8f7d46c484a396e9df7d131b4d709744473454f so that I can verify this in the next update cycle.
