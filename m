From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 24 Apr 2022 19:20:45 +0000
Message-ID: <167220.rc857168219@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc846039500@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc846039500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r857168219
X-GitHub-Login: ajs124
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

Maybe it would have been better to specify all dependencies for each package explicitly, but that's not how it's done right now and this won't change anytime soon, because it would basically mean having to change every single nix package.

The harm of adding random dependencies is that this might actually somehow break the build, e.g. when cross compiling plus it just adds code that, at best, does nothing
