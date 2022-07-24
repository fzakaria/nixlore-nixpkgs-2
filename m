From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: init at unstable-2022-07-20
Date: Sun, 24 Jul 2022 20:01:36 +0000
Message-ID: <182432.rc928305747@nixpkgs.nixlore.dev>
In-Reply-To: <182432.rc928272226@nixpkgs.nixlore.dev>
References: <182432@nixpkgs.nixlore.dev> <182432.rc928272226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182432#discussion_r928305747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    description = "A browser using the SerenityOS LibWeb engine with a Qt GUI";
> +    homepage = "https://github.com/awesomekling/ladybird";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ fgaz ];
> +    # SerenityOS only works on x86, and can only be built on unix systems
> +    platforms = intersectLists platforms.unix (platforms.x86_64 ++ platforms.i686);
> +    # We use patchelf in preFixup
> +    broken = !gcc11Stdenv.isLinux;

cygwin, freebsd, solaris, netbsd, openbsd, redox is normally ignored when choosing meta.platforms.



> edit: even if we coalesce `platform` and `broken`:

oh yeah, then it would be ``platforms = platforms.linux``. Just saying we should keep things simple and not set broken if it never worked before.
