From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-auditable-cargo-wrapper: use makeWrapper
Date: Mon, 24 Apr 2023 19:40:56 +0000
Message-ID: <227992.rc1175710235@nixpkgs.nixlore.dev>
In-Reply-To: <227992.rc1175677298@nixpkgs.nixlore.dev>
References: <227992@nixpkgs.nixlore.dev> <227992.rc1175677298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227992#discussion_r1175710235
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix b/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
> @@ -1,10 +1,13 @@
> [...]
>      mainProgram = "cargo";
>    };
> -}
> +} ''
> +  mkdir -p $out/bin
> +  makeWrapper ${cargo}/bin/cargo $out/bin/cargo \
> +      --set CARGO_AUDITABLE_IGNORE_UNSUPPORTED 1 \
> +      --prefix PATH : ${lib.makeBinPath [ cargo cargo-auditable ]}

>  Use 2 spaces of indentation per indentation level in Nix expressions, 4 spaces in shell scripts. 

I've always read this is meaning 4 spaces inside shell scripts inside Nix expressions, but I suppose the other reading is valid.
