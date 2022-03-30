From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backend: deprecate phases
Date: Wed, 30 Mar 2022 08:15:25 +0000
Message-ID: <161548.rc838247707@nixpkgs.nixlore.dev>
In-Reply-To: <161548.rc838122167@nixpkgs.nixlore.dev>
References: <161548@nixpkgs.nixlore.dev> <161548.rc838122167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161548#discussion_r838247707
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
> @@ -35,7 +35,9 @@ installSanePath = path: ''
>  in
>  stdenv.mkDerivation {
>    name = "sane-config";
> -  phases = "installPhase";
> +  dontUnpack = true;
> +  dontPatch = true;

i thought, that everything should stay the same as before and disable them. But i am in favor of enabling them.
