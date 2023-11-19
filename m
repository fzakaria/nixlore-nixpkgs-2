From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Sun, 19 Nov 2023 22:38:34 +0000
Message-ID: <239349.rc1398508827@nixpkgs.nixlore.dev>
In-Reply-To: <239349.rc1239712749@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.rc1239712749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1398508827
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/inkscape/extensions
> +    make install DESTDIR=$out PREFIX=

For the record, using `dontUsePipInstall` stopped working due to https://github.com/nixos/nixpkgs/commit/6c85fff302615c62bf4f632bca661bc48298b0a3, which introduces a new pypaInstallHook without a corresponding dont* option.

It still feels weird to me to change the format to "other" when I know this is a setuptools project, so I've opted to override the buildPhase to call `make` again.

Happy to tackle this some other way if you prefer.
