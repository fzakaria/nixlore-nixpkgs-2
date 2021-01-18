From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Mon, 18 Jan 2021 08:43:00 +0000
Message-ID: <109711.rc559396507@nixpkgs.nixlore.dev>
In-Reply-To: <109711.patch.625ca89650b9@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.patch.625ca89650b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r559396507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/bookstack/composer-env.nix b/pkgs/servers/web-apps/bookstack/composer-env.nix
> @@ -0,0 +1,238 @@
> [...]
> +        runHook postInstall
> +    '';
> +  } // extraArgs);
> +in
> +{
> +  composer = stdenv.lib.makeOverridable composer;
> +  buildZipPackage = stdenv.lib.makeOverridable buildZipPackage;
> +  buildPackage = stdenv.lib.makeOverridable buildPackage;

```suggestion
  composer = lib.makeOverridable composer;
  buildZipPackage = lib.makeOverridable buildZipPackage;
  buildPackage = lib.makeOverridable buildPackage;
```

We no longer do this according to the contribution guide.
