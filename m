From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get_iplayer: bugfix
Date: Sun, 20 Aug 2023 07:04:38 +0000
Message-ID: <250246.rc1299317418@nixpkgs.nixlore.dev>
In-Reply-To: <250246.patch.1078d765f989@nixpkgs.nixlore.dev>
References: <250246@nixpkgs.nixlore.dev> <250246.patch.1078d765f989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250246#discussion_r1299317418
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/get_iplayer/default.nix b/pkgs/applications/misc/get_iplayer/default.nix
> @@ -11,8 +11,8 @@ perlPackages.buildPerlPackage rec {
>      sha256 = "+ChCF27nmPKbqaZVxsZ6TlbzSdEz6RfMs87NE8xaSRw=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ perl ] ++ lib.optional stdenv.isDarwin shortenPerlShebang;
> +  nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.isDarwin shortenPerlShebang;
> +  buildInputs = [ perl ];

This could be a seperate commit with subject: "get_iplayer: Fix: Switch buildInputs and nativeBuildInputs"
