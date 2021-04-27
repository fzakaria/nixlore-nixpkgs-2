From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: fix build on darwin
Date: Tue, 27 Apr 2021 12:39:39 +0000
Message-ID: <120707.rc621168075@nixpkgs.nixlore.dev>
In-Reply-To: <120707.patch.9b2ec3bc7244@nixpkgs.nixlore.dev>
References: <120707@nixpkgs.nixlore.dev> <120707.patch.9b2ec3bc7244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120707#discussion_r621168075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ffsend/default.nix b/pkgs/tools/misc/ffsend/default.nix
> @@ -29,7 +29,7 @@ buildRustPackage rec {
>  
>    nativeBuildInputs = [ cmake pkg-config installShellFiles ];
>    buildInputs =
> -    if stdenv.isDarwin then (with darwin.apple_sdk.frameworks; [ CoreFoundation CoreServices Security AppKit ])
> +    if stdenv.isDarwin then [libiconv] ++ (with darwin.apple_sdk.frameworks; [ CoreFoundation CoreServices Security AppKit ])

While we are at it: can we remove darwin from inputs?
