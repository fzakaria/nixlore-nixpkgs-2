From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbep: 0.1.0 -> 0.2.0
Date: Sat, 20 Mar 2021 20:44:18 +0000
Message-ID: <117058.rc598157587@nixpkgs.nixlore.dev>
In-Reply-To: <117058.patch.3fc0f7abcda1@nixpkgs.nixlore.dev>
References: <117058@nixpkgs.nixlore.dev> <117058.patch.3fc0f7abcda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117058#discussion_r598157587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rsbep/default.nix b/pkgs/tools/backup/rsbep/default.nix
> @@ -18,16 +20,22 @@ stdenv.mkDerivation {
> [...]
>  
> -    substituteInPlace freeze.sh --replace /bin/ls ls
> -
>      # Remove unneded binary
>      rm poorZFS.py
>    '';
>  
> +  passthru.tests = runCommand "test-rsbep" {} ''

Why don't we run this as `installCheckPhase`?
