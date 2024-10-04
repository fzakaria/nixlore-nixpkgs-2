From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Fri, 04 Oct 2024 16:49:44 +0000
Message-ID: <238757.rc1787986762@nixpkgs.nixlore.dev>
In-Reply-To: <238757.rc1787820689@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.rc1787820689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1787986762
X-GitHub-Login: natsukagami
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

I think this has something to do with my CFLAGS having spaces inside. I wasn't able to figure out how to do that with `makeFlags`, and saw some other nixpkgs derivation doing this instead, so I copied
