From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kabeljau: init at 1.0.1
Date: Mon, 25 Apr 2022 06:55:55 +0000
Message-ID: <168930.rc857308680@nixpkgs.nixlore.dev>
In-Reply-To: <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev> <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930#discussion_r857308680
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp ${pname}.sh $out/bin/${pname}
> +    wrapProgram $out/bin/${pname} --suffix PATH : ${
> +      lib.makeBinPath [ bash dialog ]

```suggestion
      lib.makeBinPath [ dialog ]
```
