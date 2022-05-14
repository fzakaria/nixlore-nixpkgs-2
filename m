From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.1.0
Date: Sat, 14 May 2022 22:00:25 +0000
Message-ID: <171694.rc873078954@nixpkgs.nixlore.dev>
In-Reply-To: <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
References: <171694@nixpkgs.nixlore.dev> <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171694#discussion_r873078954
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +      -DBUILD_SHARED_LIBS=OFF \
> +      -DCMAKE_INSTALL_PREFIX:PATH="$out/lib/gittyup" \
> +      -B "./." \
> +      -S "$src"
> +  '';
> +
> +  installPhase = ''
> +    ninja install

This could be done automatically, overwriting the `installPhase` is usually not good practice.
If you need to add something to the install phase, you can use `preInstall` or `postInstall`
