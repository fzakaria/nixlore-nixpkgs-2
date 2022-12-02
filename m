From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Fri, 02 Dec 2022 20:09:33 +0000
Message-ID: <182360.rc1038494628@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc1038210487@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc1038210487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r1038494628
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    sed -r 's|(gscall, size, ")cp |\1${coreutils}/bin/cp |' cups-pdf.c -i
> +  '';
> +
> +  # gcc command line is taken from original cups-pdf's README file
> +  # https://fossies.org/linux/cups-pdf/README
> +  buildPhase = ''
> +    runHook preBuild
> +    gcc -O9 -s cups-pdf.c -o cups-pdf -lcups

Hmmmm, I don't know much about Darwin.  Following the first hint in https://nixos.org/manual/nixpkgs/stable/#sec-darwin , I replaced `gcc` with `$CC`.  Hopefully, this calls `clang` and the command line still works.  On `x86_64-linux`, the package still builds fine with this change (and the test passes).

Can you try if this works on Darwin.
