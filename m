From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 12:44:02 +0000
Message-ID: <230429.rc1186847021@nixpkgs.nixlore.dev>
In-Reply-To: <230429.rc1186817489@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.rc1186817489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186847021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      sha256 = "CkzbQWNeQGoISc0NPwPK99l8q4qhPShwfVMtAInVYSY=";
>    };
>  
> +  patches = [
> +    ./reproducibility_fix.patch

Well, reproducibility is not really a NixOS specific concern so it would better be addressed upstream.

And I would expect this to have serious effect on performance-critical code so in case, I think we should eschew reproducibility until we can do it in a way that does not affect performance.
