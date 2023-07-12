From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 12 Jul 2023 12:57:22 +0000
Message-ID: <239969.rc1261142132@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1246526312@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1246526312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1261142132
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

@SuperSandro2000 I switched to using 1 hash per file, and I added a `passthru.updateScript` that should aid with updating these hashes. Hence I'm marking this conversation as resolved.
