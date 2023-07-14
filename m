From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Fri, 14 Jul 2023 22:46:10 +0000
Message-ID: <236407.rc1264225663@nixpkgs.nixlore.dev>
In-Reply-To: <236407.rc1262988083@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.rc1262988083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1264225663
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

That's an interesting question! I haven't tried it before, and my gut tells me no unless you override it using an overlay, but it could be worth trying.
