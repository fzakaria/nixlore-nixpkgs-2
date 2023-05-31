From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Wed, 31 May 2023 13:26:16 +0000
Message-ID: <234814.rc1211717459@nixpkgs.nixlore.dev>
In-Reply-To: <234814.patch.a1cfd90e10d1@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev> <234814.patch.a1cfd90e10d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#discussion_r1211717459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -24,7 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-OKLsNGl94EDyLgP2X2tiwihgRQFXGvf5XgXwgX+JEpk=";
>    };
>  
> -  nativeBuildInputs = [ nodejs yarn fixup_yarn_lock npmHooks.npmInstallHook ];
> +  nativeBuildInputs = [ nodejs yarn fixup_yarn_lock python3 npmHooks.npmInstallHook ] ++ lib.optional stdenv.isDarwin darwin.cctools;

nit: we should split that into multiple lines
