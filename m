From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 21:45:00 +0000
Message-ID: <121546.rc633009379@nixpkgs.nixlore.dev>
In-Reply-To: <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r633009379
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,84 @@
> [...]
>  
> -  # TODO: Probably this hase to be tidied up..
> -  # make install requires beeing. disabling the root checks
> -  # dosen't work. Copying the files manually which can be found
> -  # in ubuntu -dev -classic, -example packages:
> -  # maybe some of those files can be removed again
> -  installPhase = "cp -r gen/firebird $out";
> +    configureFlags = base.configureFlags ++ [ "--with-system-icu" ];

Would it make sense to instead
```nix
inherit (callPackages ../servers/firebird { icu = null; }) firebird_2_5;
```
