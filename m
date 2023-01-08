From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Sun, 08 Jan 2023 22:59:22 +0000
Message-ID: <208712.rc1064216381@nixpkgs.nixlore.dev>
In-Reply-To: <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1064216381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +  package = pkgs.stdenv.mkDerivation rec {
> +    pname = "cloudlog";
> +    version = src.version;
> +    src = pkgs.cloudlog;
> +    patchPhase = ''
> +      substituteInPlace index.php \
> +        --replace "define('ENVIRONMENT', 'development');" "define('ENVIRONMENT', getenv('CI_ENV'));"
> +    '';

Why not add a default to getenv and patch it at the package level?
