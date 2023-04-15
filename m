From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sat, 15 Apr 2023 18:04:32 +0000
Message-ID: <225401.rc1167617597@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.3e9ada551f3b@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.3e9ada551f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167617597
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/deployer/default.nix b/pkgs/development/php-packages/deployer/default.nix
> @@ -1,29 +1,21 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://deployer.org/releases/v${version}/${pname}.phar";
> -    sha256 = "09mxwfa7yszsiljbkxpsd4sghqngl08cn18v4g1fbsxp3ib3kxi5";
> +  src = fetchFromGitHub {
> +    owner = "deployphp";
> +    repo = "deployer";
> +    rev = "d99377d71ebbc39a586b39486c5a92ef6d3b7074";

What about using `v${finalAttrs.version}^`?
