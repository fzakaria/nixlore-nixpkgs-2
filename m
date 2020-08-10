From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfbgraph: 0.2.3 -> 0.2.4
Date: Mon, 10 Aug 2020 12:59:51 +0000
Message-ID: <95048.rc467885314@nixpkgs.nixlore.dev>
In-Reply-To: <95048.rc467832499@nixpkgs.nixlore.dev>
References: <95048@nixpkgs.nixlore.dev> <95048.rc467832499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95048#discussion_r467885314
X-GitHub-Login: dasj19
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

Sorry totally overseen that. Now it should be covered.
