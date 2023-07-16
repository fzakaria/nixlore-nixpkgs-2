From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone-kingdoms: init at 0.5.0
Date: Sun, 16 Jul 2023 00:17:21 +0000
Message-ID: <240975.rc1264586992@nixpkgs.nixlore.dev>
In-Reply-To: <240975.patch.20755b90dc1e@nixpkgs.nixlore.dev>
References: <240975@nixpkgs.nixlore.dev> <240975.patch.20755b90dc1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240975#discussion_r1264586992
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stone-kingdoms/default.nix b/pkgs/games/stone-kingdoms/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A real-time strategy game made with LÖVE based on the original Stronghold by Firefly studios";
> +    homepage = "https://gitlab.com/stone-kingdoms/stone-kingdoms";
> +    platforms = platforms.linux;
> +    license = licenses.asl20;

Given what was said, 
```suggestion
    license = with licenses; [ 
      asl20 # engine
      unfree # game assets 
    ];
```
