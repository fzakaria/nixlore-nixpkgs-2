From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 09:40:55 +0000
Message-ID: <122322.rc632411294@nixpkgs.nixlore.dev>
In-Reply-To: <122322.rc628897100@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.rc628897100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632411294
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,43 @@
> [...]
> +    make PREFIX=$out install
> +    mv $out/share/texmf/tex $tex
> +    ln -s "$tex" "$out/share/texmf/tex"
> +
> +    runHook postInstall
> +  '';
> +
> +  outputs = [ "out" "tex" ];

Done
