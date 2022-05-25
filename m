From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Wed, 25 May 2022 05:35:29 +0000
Message-ID: <173782.rc881234067@nixpkgs.nixlore.dev>
In-Reply-To: <173782.rc880869121@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.rc880869121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r881234067
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    gobject-introspection
> +    python3
> +  ];
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(
> +      --prefix PATH : "${lib.makeBinPath [ gobject-introspection ]}"
> +    )

`wrapPythonPrograms` does that but it would require propagating them.
