From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 18:44:57 +0000
Message-ID: <176694.rc891593946@nixpkgs.nixlore.dev>
In-Reply-To: <176694.rc891350919@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.rc891350919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891593946
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo_cross.nix b/pkgs/development/compilers/rust/cargo_cross.nix
> @@ -0,0 +1,14 @@
> [...]
> +  depsBuildBuild = [ makeShellWrapper ];
> +
> +} ''
> +  mkdir -p $out/bin
> +  ln -s ${pkgsBuildBuild.cargo}/share $out/share
> +
> +  makeWrapper "${pkgsBuildBuild.cargo}/bin/cargo" "$out/bin/cargo" \
> +    --prefix PATH : "${rustc}/bin"

a single symbolic link of the share folder seems to work. I'm not sure that a recursive shadow copy is necessary.
