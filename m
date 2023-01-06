From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Fri, 06 Jan 2023 14:14:22 +0000
Message-ID: <93436.rc1063466929@nixpkgs.nixlore.dev>
In-Reply-To: <93436.patch.526557d31b97@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.patch.526557d31b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r1063466929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +  preFixup = ''
> +    # Patch installed files
> +    patchShebangs $out/opt/Vivado/$version/bin
> +    patchShebangs $out/opt/SDK/$version/bin
> +
> +    # Hack around lack of libtinfo in NixOS
> +    ln -s $ncurses/lib/libncursesw.so.6 $out/opt/Vivado/$version/lib/lnx64.o/libtinfo.so.5
> +    ln -s $ncurses/lib/libncursesw.so.6 $out/opt/SDK/$version/lib/lnx64.o/libtinfo.so.5

We can change that name with patchelf which is a bit cleaner
