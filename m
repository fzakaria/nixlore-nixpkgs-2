From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] czkawka: 3.2.0 -> 3.3.0
Date: Sat, 20 Nov 2021 19:35:03 +0000
Message-ID: <146757.rc753706742@nixpkgs.nixlore.dev>
In-Reply-To: <146757.rc753682689@nixpkgs.nixlore.dev>
References: <146757@nixpkgs.nixlore.dev> <146757.rc753682689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146757#discussion_r753706742
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -36,10 +36,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    if [[ "$("$out/bin/${pname}_cli" --version)" == "${pname} ${version}" ]]; then
> +      echo '${pname} smoke check passed'
> +    else
> +      echo '${pname} smoke check failed'
> +      return 1
> +    fi
> +  '';
> +

we have testVersion https://github.com/NixOS/nixpkgs/blob/eea701553efe6bf30f9e24262036df99bba5f1f8/pkgs/build-support/trivial-builders.nix#L724
