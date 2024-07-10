From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Wed, 10 Jul 2024 17:49:45 +0000
Message-ID: <219942.rc1672725566@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1672725566
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  );
> +  loadJars = concatStringsSep "\n" (
> +    forEach libJars
> +      (
> +        jar: "cp ${jar} $out/lib/"
> +      )
> +  );
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
