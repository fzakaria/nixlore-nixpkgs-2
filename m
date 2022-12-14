From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Wed, 14 Dec 2022 00:58:22 +0000
Message-ID: <171202.rc1047902269@nixpkgs.nixlore.dev>
In-Reply-To: <171202.rc1044568653@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.rc1044568653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1047902269
X-GitHub-Login: thomasjm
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

Huh? `runCommandNoCC` isn't used at all in the current master branch of Nixpkgs. It's aliased to `runCommand`. I did it but I think I'd better change it back if you don't mind.

All sizes are in one derivation now.
