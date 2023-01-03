From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Tue, 03 Jan 2023 23:17:45 +0000
Message-ID: <208380.rc1061028178@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187264@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1061028178
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +stdenv.mkDerivation ({
> +  pname = lib.concatMapStringsSep "-" (package: package.name) sortedPackages;
> +  version = lib.concatMapStringsSep "-" (package: package.revision) sortedPackages;
> +  src = map (package:
> +    if os != null && builtins.hasAttr os package.archives then package.archives.${os} else package.archives.all
> +  ) packages;
> +  buildInputs = [ unzip ] ++ buildInputs;

oops! thank you for your time :) Fixed it in [8ca4470](https://github.com/NixOS/nixpkgs/pull/208380/commits/8ca4470a5e72131b3687856cd60848dd46dda4a7)
