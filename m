From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Fri, 04 Oct 2024 17:58:33 +0000
Message-ID: <238757.rc1788096953@nixpkgs.nixlore.dev>
In-Reply-To: <238757.rc1787822204@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.rc1787822204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1788096953
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttaenc/package.nix b/pkgs/by-name/tt/ttaenc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    # From the Makefile, with `-msse` removed, since we have those on by x86_64 by default.
> +    makeFlagsArray+=(CFLAGS="-Wall -O3 -fomit-frame-pointer -funroll-loops -fforce-addr -falign-functions=4")
> +  '';
> +
> +  postInstall = ''
> +    # Copy docs
> +    install -dm755 "$out/share/doc/${finalAttrs.name}"
> +    install -m644 "ChangeLog-${finalAttrs.version}" README "$out/share/doc/${finalAttrs.name}"

Good point actually. The default `umask` should enforce 644 but it isn't explicit. In that regards yours is better.
