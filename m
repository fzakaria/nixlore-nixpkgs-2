From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Fri, 09 Jul 2021 23:10:26 +0000
Message-ID: <129710.rc667249433@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc666857708@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc666857708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r667249433
X-GitHub-Login: SuperSandro2000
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

nixpkgs-fmt does not enforce the new lines to prevent to many changes. I will not remember this conversation and the next time anything changes in this file I will probably come up with the formatting again. Just follow it, it is used everywhere in nixpkgs and does not cause unnecessary merge conflicts.
