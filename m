From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 4.12 -> 5.1
Date: Wed, 03 May 2023 11:04:38 +0000
Message-ID: <229638.rc1183542752@nixpkgs.nixlore.dev>
In-Reply-To: <229638.patch.c55837d0e6ef@nixpkgs.nixlore.dev>
References: <229638@nixpkgs.nixlore.dev> <229638.patch.c55837d0e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229638#discussion_r1183542752
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -73,41 +72,15 @@ stdenv.mkDerivation rec {
> [...]
> +    # this patch removes the online_wiggle GncQuotes tesst
> +    ./0005-remove-gncquotes-online-wiggle.patch
>    ];
>  
>    # this needs to be an environment variable and not a cmake flag to suppress
>    # guile warning
> -  GUILE_AUTO_COMPILE="0";
> +  GUILE_AUTO_COMPILE = "0";

```suggestion
  env.GUILE_AUTO_COMPILE = "0";
```
