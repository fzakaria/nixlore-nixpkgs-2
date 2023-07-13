From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Thu, 13 Jul 2023 19:43:59 +0000
Message-ID: <236407.rc1262988083@nixpkgs.nixlore.dev>
In-Reply-To: <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1262988083
X-GitHub-Login: tjni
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

1. Can the `withPackages` function itself can be the sole export of `withPackages.nix`?
2. There is a pattern I have seen elsewhere that could be considered here. Consider [this snippet](https://github.com/NixOS/nixpkgs/blob/f74ac095c9ee174b221f72f50d5d47f2de427e40/pkgs/servers/monitoring/prometheus/sql-exporter.nix#L26), the passthru can reference the package itself passed in at the top of that file. This can work because the nix language is executed lazily. This can be leveraged to keep the main definition of evcxr that was currently extracted into evcxr.nix in the default.nix file.
