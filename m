From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Sat, 28 May 2022 21:30:30 +0000
Message-ID: <174759.rc884180556@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc883186094@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc883186094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r884180556
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
> @@ -0,0 +1,83 @@
> [...]
> +        If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
> +        If you would like to use patches sm64ex distributes as makeflags, add them to the "compileFlags" attribute.
> +      '';
> +    mainProgram = "sm64ex";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ ivar ];
> +    platforms = platforms.unix;
> +  } // attrs.meta or { };

See the comment about `nativeBuildInputs`, this has the same issue problem.

Changed from `attrs.meta or {}` -> `attrs.meta`.
