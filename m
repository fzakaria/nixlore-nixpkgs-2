From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkrom: init at 1.0.1
Date: Thu, 20 Aug 2020 18:35:41 +0000
Message-ID: <95842.rc474191716@nixpkgs.nixlore.dev>
In-Reply-To: <95842.patch.8c22c8837683@nixpkgs.nixlore.dev>
References: <95842@nixpkgs.nixlore.dev> <95842.patch.8c22c8837683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95842#discussion_r474191716
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/mkrom/default.nix b/pkgs/development/tools/misc/mkrom/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ asciidoc libxslt.bin ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv bin/mkrom $out/bin
> +  '';

`cmake` has install stanzas. Did you try without `installPhase`? Removing this should also properly install the man pages.
