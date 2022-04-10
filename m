From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 10 Apr 2022 16:48:52 +0000
Message-ID: <167220.rc846807112@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc846039500@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc846039500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r846807112
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    leaveDotGit = true;
> +    sha256 = "sha256-eNQz3xXG1xxaSfJWpkuLnxCKvCplaNbYlyawhNbMNd0=";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = with pkgs; [
> +    file cmake gnumake curl tcsh

OK, that is fine, but what if `stdenv.mkDerivation` was suddenly refactored and this automatic dependency was gone? Is it not better to specify all dependencies for each package explicitly, so it does not make any assumptions on anything else? If the dependency is already satisfied, there is no harm to it anyway, right?
