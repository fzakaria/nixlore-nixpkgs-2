From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libunwind: cross-fixes
Date: Tue, 07 Dec 2021 07:18:04 +0000
Message-ID: <149100.rc763696519@nixpkgs.nixlore.dev>
In-Reply-To: <149100.patch.cc2abedb5bf5@nixpkgs.nixlore.dev>
References: <149100@nixpkgs.nixlore.dev> <149100.patch.cc2abedb5bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149100#discussion_r763696519
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
> @@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> -  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
> +  postPatch = if stdenv.cc.isClang then ''

@sternenseemann I guess it does not make sense to compile libunwind for clang at all than?
