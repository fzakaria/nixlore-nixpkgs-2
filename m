From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Fri, 14 Jul 2023 22:39:17 +0000
Message-ID: <236407.rc1264223032@nixpkgs.nixlore.dev>
In-Reply-To: <236407.rc1262988083@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.rc1262988083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1264223032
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

Okay, I've done this refactor and it seems to work. Certainly makes the PR nicer :)

I haven't used this pattern before, does it do the right thing with respect to overrides? For example, if I do `(evcxr.override {...}).withPackages [...]`, will the `withPackages` receive the overridden `evcxr`?
