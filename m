From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nice-dcv-client: init at 2020.2.1737-1
Date: Mon, 07 Dec 2020 21:50:04 +0000
Message-ID: <103939.rc537858483@nixpkgs.nixlore.dev>
In-Reply-To: <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
References: <103939@nixpkgs.nixlore.dev> <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103939#discussion_r537858483
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/nice-dcv-client/default.nix b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    cd $out
> +    rpm2cpio $src | ${cpio}/bin/cpio -idm
> +
> +    patchelf \
> +      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      usr/libexec/dcvviewer/dcvviewer
> +
> +    libdir=usr/lib64

is it possible to install it into $out/lib64? The standard `fixupPhase` should then patch the RPATH of the libraries automatically (assuming that the dependencies are in `buildInputs`). The `autoPatchelfHook` can also help here.
