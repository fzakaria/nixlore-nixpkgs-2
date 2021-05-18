From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libidn: 1.36 -> 1.37
Date: Tue, 18 May 2021 10:17:59 +0000
Message-ID: <123330.rc634243642@nixpkgs.nixlore.dev>
In-Reply-To: <123330.rc634192214@nixpkgs.nixlore.dev>
References: <123330@nixpkgs.nixlore.dev> <123330.rc634192214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123330#discussion_r634243642
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn/default.nix b/pkgs/development/libraries/libidn/default.nix
> @@ -1,24 +1,22 @@
> [...]
> +    sha256 = "1hljls9rkilh04dwiwg388wk8djkac8idijrdysqq2nqbh6rg3iw";
>    };
>  
>    outputs = [ "bin" "dev" "out" "info" "devdoc" ];
>  
> -  # broken with gcc-7
> -  #doCheck = !stdenv.isDarwin && !stdenv.hostPlatform.isMusl;
> +  doCheck = true;

It looks like the default is false (`pkgs.config.doCheckByDefault`).

Anyway, I’ll change shortly to use the default behavior and remove this line. Then, having tests is just a matter of tessing `doCheckByDefault`.
