From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad-unstable: 2022-06-21 -> 2022-09-18
Date: Thu, 22 Sep 2022 10:46:13 +0000
Message-ID: <191887.rc977500321@nixpkgs.nixlore.dev>
In-Reply-To: <191887.rc976063593@nixpkgs.nixlore.dev>
References: <191887@nixpkgs.nixlore.dev> <191887.rc976063593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191887#discussion_r977500321
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -151,15 +153,19 @@ stdenv.mkDerivation rec {
> [...]
>    ++ optional (withScripting) wxPython
>    ++ optional (withNgspice) libngspice
>    ++ optional (withOCC) opencascade-occt
>    ++ optional (debug) valgrind
>    ;
>  
> +  # started becoming necessary halfway into 2022, not sure what changed to break a test...
> +  preInstallCheck = optionals (withNgspice) [ "export LD_LIBRARY_PATH=${libngspice}/lib" ];

https://gitlab.com/kicad/code/kicad/-/issues/12491
