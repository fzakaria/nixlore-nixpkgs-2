From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix build on aarch64-darwin
Date: Thu, 07 Jul 2022 08:27:39 +0000
Message-ID: <180450.rc915603678@nixpkgs.nixlore.dev>
In-Reply-To: <180450.patch.a64e151d26c7@nixpkgs.nixlore.dev>
References: <180450@nixpkgs.nixlore.dev> <180450.patch.a64e151d26c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180450#discussion_r915603678
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
> @@ -13,20 +18,24 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = lib.optionals stdenv.isDarwin [
>      cctools
>      fixDarwinDylibNames
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    autoSignDarwinBinariesHook

Seems good to me, after checking what other packages do, it's the same solution. But I cannot test it.
