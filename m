From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.4 -> 1.4.5
Date: Sat, 23 May 2020 09:42:51 +0000
Message-ID: <88609.rc429531684@nixpkgs.nixlore.dev>
In-Reply-To: <88609.rc429508068@nixpkgs.nixlore.dev>
References: <88609@nixpkgs.nixlore.dev> <88609.rc429508068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88609#discussion_r429531684
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -41,9 +37,10 @@ stdenv.mkDerivation rec {
>  
>    checkInputs = [ file ];
>    doCheck = true;
> -  preCheck = ''
> +  checkPhase = ''

It seems that most overridden checkPhases do not run hooks, but some do. I have added runHooks.
