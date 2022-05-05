From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsp-layout: fix postInstall
Date: Thu, 05 May 2022 07:12:22 +0000
Message-ID: <171569.rc865611780@nixpkgs.nixlore.dev>
In-Reply-To: <171569.rc865442477@nixpkgs.nixlore.dev>
References: <171569@nixpkgs.nixlore.dev> <171569.rc865442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171569#discussion_r865611780
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bsp-layout/default.nix b/pkgs/tools/misc/bsp-layout/default.nix
> @@ -17,14 +24,22 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "PREFIX=$(out)" ];
>  
>    postInstall = ''
> -    substituteInPlace $out/bin/bsp-layout --replace 'bc ' '${bc}/bin/bc '
> +    substituteInPlace $out/lib/bsp-layout/layout.sh --replace 'bc ' '${bc}/bin/bc '
> +    substituteInPlace $out/lib/bsp-layout/layouts/tall.sh --replace 'bc ' '${bc}/bin/bc '

Done :ok_hand:
