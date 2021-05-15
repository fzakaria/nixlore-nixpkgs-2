From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 22:17:17 +0000
Message-ID: <121546.rc633012075@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc633009379@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc633009379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r633012075
X-GitHub-Login: superherointj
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

One thing that possibly could work the same would be to provide ICU 3.0 if available.
