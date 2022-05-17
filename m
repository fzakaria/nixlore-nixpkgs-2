From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.7.0
Date: Tue, 17 May 2022 01:18:11 +0000
Message-ID: <173027.rc874275494@nixpkgs.nixlore.dev>
In-Reply-To: <173027.rc873836094@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev> <173027.rc873836094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027#discussion_r874275494
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -1,39 +1,29 @@
> [...]
> -  '';
> +  tags = [ "pkcs11" ];
>  
> -  #doCheck = true; # broken by tzdata: 2018g -> 2019a
> -  checkPhase = ''
> -    make test PKGS=github.com/theupdateframework/notary/cmd/notary
> -  '';
> +  checkFlags = [ "-short" ];

Nice work. 
Also, I think `buildGoModule` needs some tweaks.
