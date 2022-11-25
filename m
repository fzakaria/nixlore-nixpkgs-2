From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 11:06:08 +0000
Message-ID: <202015.rc1032316847@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.1b23119f2186@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.1b23119f2186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032316847
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix b/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
> @@ -5,11 +5,13 @@
> [...]
> +, PCSC
>  }:
>  
>  qtModule {
>    pname = "qtconnectivity";
>    qtInputs = [ qtbase qtdeclarative ];
> -  buildInputs = [ bluez ];
> +  buildInputs = lib.optionals (!stdenv.isDarwin) [ bluez ];

```suggestion
  buildInputs = lib.optionals (stdenv.isLinux) [ bluez ];
```
