From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Fri, 09 Dec 2022 15:29:38 +0000
Message-ID: <171202.rc1044568653@nixpkgs.nixlore.dev>
In-Reply-To: <171202.patch.edb7e6721678@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.patch.edb7e6721678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1044568653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/default.nix b/pkgs/applications/editors/jupyter-kernels/coq/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    buildInputs = [ imagemagick ];
> +
> +    dontConfigure = true;
> +    dontInstall = true;
> +
> +    buildPhase = ''
> +      convert ./ide/coqide/coq.png -resize ${size}x${size} $out
> +    '';

Please generate all sizes in one derivation. Also this should use runCommandNoCC
