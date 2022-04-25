From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kabeljau: init at 1.0.1
Date: Mon, 25 Apr 2022 02:38:28 +0000
Message-ID: <168930.rc857222865@nixpkgs.nixlore.dev>
In-Reply-To: <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev> <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930#discussion_r857222865
X-GitHub-Login: SuperSandro2000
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
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${
> +      lib.makeBinPath [ bash dialog ]

```suggestion
    wrapProgram $out/bin/${pname} --suffix PATH : ${
      lib.makeBinPath [ bash dialog ]
```
Why do we add bash here? Is that the shebang? If so we don't need this.
