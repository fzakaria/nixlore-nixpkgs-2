From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 09:02:21 +0000
Message-ID: <202015.rc1032144499@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032144499
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -121,19 +128,23 @@ let
> [...]
> +        {
> +          deps = [ self.qtbase.dev ];
> +          substitutions = {
> +            inherit debug;
> +            fix_qmake_libtool = ./hooks/fix-qmake-libtool.sh;
> +          };
> +        } ./hooks/qmake-hook.sh;
>      };

Could you drop this unnecessary formatting change? I don't see how the other is better and it seems accidential
