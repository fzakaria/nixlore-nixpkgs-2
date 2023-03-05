From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] katawa-shoujo: init at 1.3.1
Date: Sun, 05 Mar 2023 17:02:48 +0000
Message-ID: <214941.rc1125700829@nixpkgs.nixlore.dev>
In-Reply-To: <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
References: <214941@nixpkgs.nixlore.dev> <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214941#discussion_r1125700829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katawa-shoujo/default.nix b/pkgs/games/katawa-shoujo/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +    gameBin = if stdenv.hostPlatform.isDarwin then
> +      "${gameInstallDir}/Contents/MacOS/'Katawa Shoujo'"
> +    else
> +      "${gameInstallDir}/'Katawa Shoujo'.sh";
> +    gameDataDir = if stdenv.hostPlatform.isDarwin then
> +      "${gameInstallDir}/Contents/Resources/autorun"
> +    else
> +      gameInstallDir;

We could dramatically reduce the if's here if an attr would be used
