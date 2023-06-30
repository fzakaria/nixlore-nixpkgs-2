From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Fri, 30 Jun 2023 16:03:07 +0000
Message-ID: <239969.rc1248042652@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1246526312@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1246526312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1248042652
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +20,125 @@
> [...]
> +      # at: https://github.com/scipy/scipy/pull/17965#issuecomment-1560759962
> +      mkdir $out/scipy-data
> +    '' + (lib.concatStringsSep "\n" (builtins.map (d:
> +      # From some reason, if ssl certificates are not available in this
> +      # environment, see also:
> +      # https://discourse.nixos.org/t/fetchfromgithub-with-a-postfetch-acts-weird/28444/7
> +      "${curl} --insecure https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat -o $out/scipy-data/${d}.dat"
> +    ) datasets));

> `postFetch` should be avoided as it makes it difficult to prefetch.

What do you mean by "prefetch"? Why not simply set an empty hash and see what is the correct hash in a `nix build`?
