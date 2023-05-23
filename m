From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snac2: build on darwin
Date: Tue, 23 May 2023 17:11:13 +0000
Message-ID: <231811.rc1202732996@nixpkgs.nixlore.dev>
In-Reply-To: <231811.rc1201266073@nixpkgs.nixlore.dev>
References: <231811@nixpkgs.nixlore.dev> <231811.rc1201266073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231811#discussion_r1202732996
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/snac2/default.nix b/pkgs/servers/snac2/default.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> +  CFLAGS = lib.optionals stdenv.isDarwin [
> +    "-Dst_mtim=st_mtimespec"
> +    "-Dst_ctim=st_ctimespec"
> +  ];

Updated, thanks!
