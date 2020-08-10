From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfbgraph: 0.2.3 -> 0.2.4
Date: Mon, 10 Aug 2020 11:09:04 +0000
Message-ID: <95048.rc467832499@nixpkgs.nixlore.dev>
In-Reply-To: <95048.patch.1f2a7c326d32@nixpkgs.nixlore.dev>
References: <95048@nixpkgs.nixlore.dev> <95048.patch.1f2a7c326d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95048#discussion_r467832499
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gfbgraph/default.nix b/pkgs/development/libraries/gfbgraph/default.nix
> @@ -1,23 +1,35 @@
> [...]
>  
> +  patchPhase = ''
> +    substituteInPlace autogen.sh \
> +      --replace "#!/bin/sh" "#!${pkgs.bash}/bin/bash" \
> +      --replace "which" "${pkgs.which}/bin/which"
> +  '';
> +
> +  autoreconfPhase = ''

At this point we are not using `autoreconfHook` so we should just run `NOCONFIGURE=1 ./autogen.sh` in `preConfigure` and add `autoconf automake libtool` to `nativeBuildInputs`.
