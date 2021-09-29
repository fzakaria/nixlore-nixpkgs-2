From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Wed, 29 Sep 2021 21:42:22 +0000
Message-ID: <138343.rc718906211@nixpkgs.nixlore.dev>
In-Reply-To: <138343.rc713751596@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.rc713751596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r718906211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -1,43 +1,100 @@
> [...]
> -  installPhase = ''
> -    mkdir -p $out
> -    rm "bin/"*.bat
> -    mv * $out
> +    src = let
> +      platform = if stdenv.isLinux then
> +        "linux"
> +      else if stdenv.isDarwin then

more like https://github.com/NixOS/nixpkgs/blob/956b9023e1e0d5d20eceda0e9493311ef57361d0/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix#L22
