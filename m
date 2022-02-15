From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: 4.1.2 -> 4.1.3
Date: Tue, 15 Feb 2022 08:10:18 +0000
Message-ID: <160066.rc806555242@nixpkgs.nixlore.dev>
In-Reply-To: <160066.rc806542332@nixpkgs.nixlore.dev>
References: <160066@nixpkgs.nixlore.dev> <160066.rc806542332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160066#discussion_r806555242
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
> @@ -22,6 +22,11 @@ buildGoModule rec {
>  
>    doCheck = !stdenv.isDarwin;
>  
> +  postInstall = ''
> +    mkdir -p $out/share/man/man1
> +    $out/bin/gotop --create-manpage | gzip > $out/share/man/man1/gotop.1.gz
> +  '';

I didn't know that, thanks
