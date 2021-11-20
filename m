From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] czkawka: 3.2.0 -> 3.3.0
Date: Sat, 20 Nov 2021 19:02:36 +0000
Message-ID: <146757.rc753703973@nixpkgs.nixlore.dev>
In-Reply-To: <146757.rc753682689@nixpkgs.nixlore.dev>
References: <146757@nixpkgs.nixlore.dev> <146757.rc753682689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146757#discussion_r753703973
X-GitHub-Login: 0x4A6F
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

Yeah, @jonringer infected me initially with this idea in [Nixpkgs - Adding a package to unstable/master branch](https://www.youtube.com/watch?v=fvj8H5yUKu8&t=1020s).
