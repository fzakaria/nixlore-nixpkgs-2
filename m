From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liana: init at 2.0
Date: Sun, 03 Sep 2023 17:09:35 +0000
Message-ID: <252917.rc1314290040@nixpkgs.nixlore.dev>
In-Reply-To: <252917.rc1314262063@nixpkgs.nixlore.dev>
References: <252917@nixpkgs.nixlore.dev> <252917.rc1314262063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252917#discussion_r1314290040
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/liana/default.nix b/pkgs/applications/blockchains/liana/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  buildInputs = [
> +    expat
> +    fontconfig
> +    freetype
> +    freetype.dev
> +    libGL
> +    pkg-config

Oh yeah, not needed. And I moved the runtime libs into their own variable and made use of `lib.makeLibraryPath`.

Builds and runs fine still :)
