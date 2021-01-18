From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Mon, 18 Jan 2021 08:59:10 +0000
Message-ID: <109711.rc559405922@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559396507@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559396507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r559405922
X-GitHub-Login: ymarkus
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

Fixed, thank you!
I've also fixed all other `stdenv.lib` to `lib`
