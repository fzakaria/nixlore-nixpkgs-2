From: "su-ex" <su-ex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-web, schildichat-desktop: init at 1.9.0-sc.1
Date: Thu, 28 Oct 2021 19:46:42 +0000
Message-ID: <142662.rc738706217@nixpkgs.nixlore.dev>
In-Reply-To: <142662.patch.a4b1a955fe76@nixpkgs.nixlore.dev>
References: <142662@nixpkgs.nixlore.dev> <142662.patch.a4b1a955fe76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142662#discussion_r738706217
X-GitHub-Login: su-ex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix
> @@ -0,0 +1,128 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pushd element-desktop
> +    npx tsc
> +    yarn run i18n

Running `yarn run i18n` here will wipe out any SchildiChat specific overlays.
