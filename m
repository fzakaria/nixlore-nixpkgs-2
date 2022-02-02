From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teams: Adds Darwin
Date: Wed, 02 Feb 2022 05:23:55 +0000
Message-ID: <157006.rc797281480@nixpkgs.nixlore.dev>
In-Reply-To: <157006.patch.a703e91df1d7@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev> <157006.patch.a703e91df1d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006#discussion_r797281480
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -14,109 +14,150 @@
> [...]
> +    dontBuild = true;
> +
> +    installPhase = ''
> +      runHook preInstallPhase
> +      mkdir -p $out/{Applications/${appName},bin}
> +      cp -R . $out/Applications/${appName}
> +      makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
> +      runHook postInstallPhase

```suggestion
      runHook postInstall
```
