From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Sat, 10 Jul 2021 13:53:01 +0000
Message-ID: <129710.rc667341998@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc666857708@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc666857708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r667341998
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -21,20 +43,30 @@ mkDerivation rec {
> [...]
> +    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
> +  ] ++ (
> +    assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
> +  );
> +
> +  nativeBuildInputs =
> +    [ cmake qttools ]
> +    ++ lib.optional enablePsiMedia pkg-config;

@SuperSandro2000 
1. I changed that style to one that you proposed and I also replaced all `lib.optional` to `lib.optionals` even if it’s only one element inside, thus there are no more weird indentation cases, and also less potential merge conflicts in the future
2. I also applied `nixpkgs-fmt` on that file
