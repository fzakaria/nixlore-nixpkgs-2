From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:39:14 +0000
Message-ID: <132856.rc683985026@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683985026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,129 @@
> [...]
> +  enableParallelBuilding = false;
> +
> +  patches = [
> +    ./eai_system.patch
> +  ] ++ lib.optional (coverageAnalysis != null) ./gcov-file-name.patch
> +    ++ lib.optional stdenv.isDarwin (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/gtk-osx/raw/52898977f165777ad9ef169f7d4818f2d4c9b731/patches/guile-clocktime.patch";
> +      sha256 = "12wvwdna9j8795x59ldryv9d84c1j3qdk2iskw09306idfsis207";

Can we apply the patches uncondional?
