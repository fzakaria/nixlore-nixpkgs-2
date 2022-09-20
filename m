From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 20 Sep 2022 13:58:13 +0000
Message-ID: <185825.rc975402508@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r975402508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  installPhase = ''
> +      mkdir -p $out/bin
> +      runHook preInstall
> +
> +      install -m755 engine/release/${releaseFile.${pkgName}} $out/bin/${pkgName}
> +
> +      runHook postInstall
> +    '';

```suggestion
    runHook preInstall

    install -Dm755 engine/release/${releaseFile.${pname}} $out/bin/${pname}

    runHook postInstall
  '';
```
