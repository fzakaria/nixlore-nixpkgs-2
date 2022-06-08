From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 19:05:29 +0000
Message-ID: <170953.rc892761626@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891925778@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891925778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r892761626
X-GitHub-Login: winterqt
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

I think we should at least try to open an issue since it is an issue with PhotoPrism's TensorFlow distribution(?, is that what this is? a fork? idk).
