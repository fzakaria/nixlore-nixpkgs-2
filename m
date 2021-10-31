From: "su-ex" <su-ex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-web, schildichat-desktop: init at 1.9.0-sc.1
Date: Sun, 31 Oct 2021 14:15:38 +0000
Message-ID: <142662.rc739817088@nixpkgs.nixlore.dev>
In-Reply-To: <142662.rc738706217@nixpkgs.nixlore.dev>
References: <142662@nixpkgs.nixlore.dev> <142662.rc738706217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142662#discussion_r739817088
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

Yes, only strings about the electron app will be impacted if it's about element-desktop. It's probably no issue right now, but it might be in the future. Also I didn't take a close look on everything, element-web and matrix-react-sdk shouldn't have this under any circumstances.
