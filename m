From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Thu, 19 May 2022 19:53:06 +0000
Message-ID: <173433.rc877478555@nixpkgs.nixlore.dev>
In-Reply-To: <173433.rc877474440@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.rc877474440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r877478555
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
> @@ -0,0 +1,107 @@
> [...]
> +    tar xf ${libressl.src} -C externals/
> +    mv externals/${libressl.name} externals/libressl
> +    chmod -R a+w externals/zstd
> +  '';
> +
> +  # Fixes https://github.com/NixOS/nixpkgs/issues/171173
> +  postInstall = lib.optionalString (enableCubeb && enableSdl2) ''
> +    wrapProgram "$out/bin/citra" \

The issue linked only affects the SDL interface for some reason, so it's not necessary for `citra-qt`.
(Also this is from #171955)
