From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: init at 1.2.2
Date: Mon, 22 May 2023 16:56:38 +0000
Message-ID: <230388.rc1200779419@nixpkgs.nixlore.dev>
In-Reply-To: <230388.patch.cc16bceffe7f@nixpkgs.nixlore.dev>
References: <230388@nixpkgs.nixlore.dev> <230388.patch.cc16bceffe7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230388#discussion_r1200779419
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wamr/default.nix b/pkgs/development/interpreters/wamr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    runHook postConfigure
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/bin
> +    make
> +    cp iwasm $out/bin

This should be in installPhase.
