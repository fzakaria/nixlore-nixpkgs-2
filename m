From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db-rest: init at 6.0.3
Date: Mon, 13 Nov 2023 18:39:41 +0000
Message-ID: <253655.rc1391523904@nixpkgs.nixlore.dev>
In-Reply-To: <253655.patch.a3625db6c40e@nixpkgs.nixlore.dev>
References: <253655@nixpkgs.nixlore.dev> <253655.patch.a3625db6c40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253655#discussion_r1391523904
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/db-rest/default.nix b/pkgs/servers/db-rest/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/lib
> +    cp -r * $out/lib

Just curious, did the default `npm pack`-based install hook miss something here?

You may also want to `npm prune --omit=dev` manually if you'll be overriding the install hook
