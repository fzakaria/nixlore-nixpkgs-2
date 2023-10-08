From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 21:36:42 +0000
Message-ID: <259784.rc1349780474@nixpkgs.nixlore.dev>
In-Reply-To: <259784.patch.965f09efa46a@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.patch.965f09efa46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349780474
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-autorandr/package.nix b/pkgs/by-name/sp/spice-autorandr/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [ autoconf automake libX11 libXrandr ];
> +
> +  preConfigure = ''
> +    autoreconf -is
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

This needs `runHook preInstall` here and `runHook postInstall` at the end.
