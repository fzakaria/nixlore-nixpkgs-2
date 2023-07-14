From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Fri, 14 Jul 2023 22:54:18 +0000
Message-ID: <236407.rc1264228317@nixpkgs.nixlore.dev>
In-Reply-To: <236407.rc1262988083@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.rc1262988083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1264228317
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -1,48 +1,57 @@
> [...]
> +        mkdir -p $out/bin
> +        makeWrapper ${evcxr}/bin/evcxr $out/bin/evcxr \
> +          --set EVCXR_CONFIG_DIR ${withPackages.evcxrConfigDir packageNames} \
> +          --set CARGO_HOME ${cargoHome packageNames} \
> +          --prefix PATH : ${lib.makeBinPath [rustc cargo]}
> +      '';
> +    };
> +})

FWIW I recently learned about another pattern that might work here:

https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/4
