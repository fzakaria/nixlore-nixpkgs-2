From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Fri, 04 Oct 2024 14:37:09 +0000
Message-ID: <238757.rc1787820689@nixpkgs.nixlore.dev>
In-Reply-To: <238757.patch.c609f1e37134@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.patch.c609f1e37134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1787820689
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttaenc/package.nix b/pkgs/by-name/tt/ttaenc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-ssnIsBWsxYZPCCoBV/LgnFEX0URTIctheOkltEi+PcY=";
> +  };
> +
> +  makeFlags = [ "INSDIR=$(out)/bin" ];
> +
> +  preBuild = ''
> +    # From the Makefile, with `-msse` removed, since we have those on by x86_64 by default.
> +    makeFlagsArray+=(CFLAGS="-Wall -O3 -fomit-frame-pointer -funroll-loops -fforce-addr -falign-functions=4")

just out of curiosity, is there a reason you used this here instead of just adding to the `makeFlags` attribute? does it operate semantically differently?
