From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: fix linux binary with patchelf
Date: Mon, 20 Mar 2023 15:32:32 +0000
Message-ID: <222139.rc1142308739@nixpkgs.nixlore.dev>
In-Reply-To: <222139.rc1141973236@nixpkgs.nixlore.dev>
References: <222139@nixpkgs.nixlore.dev> <222139.rc1141973236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222139#discussion_r1142308739
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -21,27 +21,63 @@ let
> [...]
>    };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "balena-cli";
> +  inherit version src;
>  
>    installPhase = ''
> -    runHook preInstall

Oops, misremembered docs, thought they were executed implicitly and didn't see them often in other derivations. Following recommendations here now: https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases. **Will be included in my next push.** 

Do you happen to know why these hooks aren't included in many other derivations? Is it just a common oversight?
