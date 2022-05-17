From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Tue, 17 May 2022 23:02:29 +0000
Message-ID: <173433.rc875331352@nixpkgs.nixlore.dev>
In-Reply-To: <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r875331352
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
> @@ -0,0 +1,119 @@
> [...]
> +    rm -rf externals/{libressl,zstd}
> +    tar -xf ${libressl.src} --strip-components 1 --one-top-level="externals/libressl"
> +    cp -r ${zstd.src} ./externals/zstd
> +  '';
> +
> +  preConfigure = ''
> +    # Trick the configure system. CMakeLists.txt#L55 function(check_submodules_present)
> +    chmod 775 -R ./externals

I think yuzu has a way nicer fix for this, we should make it possible to do the same here and upstream that some day.
