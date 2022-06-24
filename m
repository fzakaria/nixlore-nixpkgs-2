From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf5-sdk: init at 17.1.0
Date: Fri, 24 Jun 2022 17:36:50 +0000
Message-ID: <178878.rc906268990@nixpkgs.nixlore.dev>
In-Reply-To: <178878.patch.b8f5d289f5e1@nixpkgs.nixlore.dev>
References: <178878@nixpkgs.nixlore.dev> <178878.patch.b8f5d289f5e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178878#discussion_r906268990
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nrf5-sdk/default.nix b/pkgs/development/libraries/nrf5-sdk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  unpackPhase = ''
> +    unzip $src
> +  '';
> +
> +  installPhase = ''

Please run the preInstall and postInstall phases with `runHook`
