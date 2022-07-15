From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darkman: init at 1.3.1
Date: Fri, 15 Jul 2022 14:38:26 +0000
Message-ID: <181164.rc922231490@nixpkgs.nixlore.dev>
In-Reply-To: <181164.rc921711228@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev> <181164.rc921711228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164#discussion_r922231490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook preBuild
> +    make build
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make DESTDIR=$out PREFIX=/ install

> Or even better, set makeFlags = [ "PREFIX=$(out)" ];

Please do this because it does not overwrite other things done in installPhase
