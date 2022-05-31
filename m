From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Tue, 31 May 2022 10:16:43 +0000
Message-ID: <173498.rc885461357@nixpkgs.nixlore.dev>
In-Reply-To: <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev> <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885461357
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
> @@ -29,7 +29,7 @@ let self = stdenv.mkDerivation rec {
>    passthru.static = self.out;
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
> -  nativeBuildInputs = [ m4 ];
> +  nativeBuildInputs = [ m4 ] ++ lib.optional stdenv.hostPlatform.isWindows autoreconfHook;



Can you add a comment why this is needed? I.e. is this a structural problem or will this fix itself in a future gmp release?
