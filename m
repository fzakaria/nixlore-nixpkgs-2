From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 15:35:59 +0000
Message-ID: <170953.rc892541520@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891925778@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891925778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r892541520
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
> @@ -0,0 +1,89 @@
> [...]
> +          systemName = {
> +            x86_64-linux = "amd64";
> +            aarch64-linux = "arm64";
> +          }.${system} or (throw "Unsupported system");
> +        in
> +        "https://dl.photoprism.app/tensorflow/${systemName}/libtensorflow-${systemName}-${version}.tar.gz";
> +    })
> +    # Upstream tensorflow tarball (with .h's photoprism's tarball is missing)

It really puzzles me how they build it without those .h's, but somehow they do. I wonder if this will be a relevant issue for them (or be closed as "not our issue")?
