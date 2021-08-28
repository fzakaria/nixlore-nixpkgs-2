From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.libiscsi: fix build
Date: Sat, 28 Aug 2021 00:39:40 +0000
Message-ID: <135903.rc697777579@nixpkgs.nixlore.dev>
In-Reply-To: <135903.rc697759424@nixpkgs.nixlore.dev>
References: <135903@nixpkgs.nixlore.dev> <135903.rc697759424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135903#discussion_r697777579
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiscsi/default.nix b/pkgs/development/libraries/libiscsi/default.nix
> @@ -13,8 +13,13 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> +  # This can be removed after >=1.20.0, or if the build suceeds with
> +  # pie enabled (default on Musl).
> +  hardeningDisable = [ "pie" ];

I think the implication is that `pie` of any sort breaks it, but it's just that it's on by default on musl, which reveals the problem.
