From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnum4: Disable stack protector when using MinGW
Date: Sun, 08 May 2022 19:02:19 +0000
Message-ID: <171828.rc867529957@nixpkgs.nixlore.dev>
In-Reply-To: <171828.patch.d556f6c3a4b9@nixpkgs.nixlore.dev>
References: <171828@nixpkgs.nixlore.dev> <171828.patch.d556f6c3a4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171828#discussion_r867529957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>  
>    doCheck = false;
>  
> -  configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ];
> +  configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ] ++ lib.optional stdenv.hostPlatform.isMinGW [ "CFLAGS=-fno-stack-protector" ];

```suggestion
  configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ]
    ++ lib.optional stdenv.hostPlatform.isMinGW "CFLAGS=-fno-stack-protector";
```
