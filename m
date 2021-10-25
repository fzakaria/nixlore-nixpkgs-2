From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:40:17 +0000
Message-ID: <142602.rc735379993@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.7782153abb15@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.7782153abb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r735379993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -77,11 +83,11 @@ let
>        ncurses
>        which
>        perl
> -    ];
> +    ] ++ lib.optional withPython python3;
>  
>      buildInputs = []
>        ++ lib.optional withPerl perl

```suggestion
    buildInputs = lib.optional withPerl perl
```
