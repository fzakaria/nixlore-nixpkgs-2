From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix musl build
Date: Mon, 16 Aug 2021 09:53:48 +0000
Message-ID: <134293.rc689396311@nixpkgs.nixlore.dev>
In-Reply-To: <134293.rc689305817@nixpkgs.nixlore.dev>
References: <134293@nixpkgs.nixlore.dev> <134293.rc689305817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134293#discussion_r689396311
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ which ]
>      ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isMusl "-fPIC";

Right, I remember now that we've hacked in building a dynamic library into lowdown some time ago (in 0ceadf99f221cf461efa9edb34424ff6ad375119, this was requested by nix upstream), thus it is not surprising that lowdown's configure system doesn't handle this case  correctly.

The best solution, I think, would be to amend `shared.patch` so that it adds `-fPIC` to `CFLAGS` in the `Makefile`, since that patch is already included conditionally at the right time.
