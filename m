From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: unstable-2022-12-30 -> 2.1
Date: Wed, 14 Feb 2024 10:15:17 +0000
Message-ID: <256126.rc1489228523@nixpkgs.nixlore.dev>
In-Reply-To: <256126.rc1488200829@nixpkgs.nixlore.dev>
References: <256126@nixpkgs.nixlore.dev> <256126.rc1488200829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256126#discussion_r1489228523
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lemon-graph/default.nix b/pkgs/development/libraries/lemon-graph/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>    # error: no viable conversion from ...
>    doCheck = !stdenv.isDarwin;
>  
> +  # error: ISO C++17 does not allow 'register' storage class specifier
> +  postPatch = ''
> +    find . -type f -exec sed -i -e 's/register //g' {} +
> +  '';
> +

Fair enough. I copied this from https://github.com/NixOS/nixpkgs/blob/b167b2862e29e16bd609168e0d6ddc459f2a8b1b/pkgs/by-name/eb/ebtks/package.nix#L21 but I'll create an actual patch
