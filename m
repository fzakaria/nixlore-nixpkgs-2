From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 29 Jun 2023 12:17:35 +0000
Message-ID: <239969.rc1246541332@nixpkgs.nixlore.dev>
In-Reply-To: <239969.patch.1b10073ecc17@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.patch.1b10073ecc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1246541332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +20,125 @@
> [...]
> +      # https://github.com/scipy/scipy/pull/18518#issuecomment-1562350648 And
> +      # at: https://github.com/scipy/scipy/pull/17965#issuecomment-1560759962
> +      mkdir $out/scipy-data
> +    '' + (lib.concatStringsSep "\n" (builtins.map (d:
> +      # From some reason, if ssl certificates are not available in this
> +      # environment, see also:
> +      # https://discourse.nixos.org/t/fetchfromgithub-with-a-postfetch-acts-weird/28444/7
> +      "${curl} --insecure https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat -o $out/scipy-data/${d}.dat"

```suggestion
      "${lib.getBin buildPackages.curl}/bin/curl --insecure https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat -o $out/scipy-data/${d}.dat"
```
