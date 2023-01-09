From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Mon, 09 Jan 2023 22:05:50 +0000
Message-ID: <208712.rc1065149993@nixpkgs.nixlore.dev>
In-Reply-To: <208712.rc1064216381@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.rc1064216381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1065149993
X-GitHub-Login: mattmelling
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

Moved this patch to the package, and hard coded to production - leaving as development only enables some CodeIgniter profiling stuff which is not really needed unless hacking on Cloudlog.
