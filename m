From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Wed, 14 Jul 2021 12:53:37 +0000
Message-ID: <129710.rc669587138@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc669205673@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc669205673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r669587138
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -21,19 +57,42 @@ mkDerivation rec {
> [...]
> -    "-DENABLE_PLUGINS=ON"
> -  ];
> +    "-DCHAT_TYPE=${chatType}"
> +    "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
> +    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
> +  ] ++ (
> +    assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
> +  );

I also removed the argument itself.
