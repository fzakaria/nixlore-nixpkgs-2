From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forge-mtg: init at 1.6.53
Date: Sun, 28 Aug 2022 18:39:01 +0000
Message-ID: <182053.rc956766102@nixpkgs.nixlore.dev>
In-Reply-To: <182053.patch.42eb5286fa93@nixpkgs.nixlore.dev>
References: <182053@nixpkgs.nixlore.dev> <182053.patch.42eb5286fa93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182053#discussion_r956766102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/forge-mtg/default.nix b/pkgs/games/forge-mtg/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    mvn --offline -Dmaven.repo.local=${mavenRepository} -DskipTests package;
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -pv $out/{bin,share/forge}
> +    cp -av \

```suggestion
    cp -a \
```

Normally we do not log those to make the log less noisy.
