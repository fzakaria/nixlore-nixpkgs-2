From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pkgconfig: fix pkg-config not always being in PATH
Date: Mon, 02 May 2022 21:59:31 +0000
Message-ID: <171270.rc863220079@nixpkgs.nixlore.dev>
In-Reply-To: <171270.rc862949176@nixpkgs.nixlore.dev>
References: <171270@nixpkgs.nixlore.dev> <171270.rc862949176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171270#discussion_r863220079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkgconfig/default.nix b/pkgs/development/python-modules/pkgconfig/default.nix
> @@ -40,6 +40,8 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ poetry-core ];
>  
> +  # TODO: figure out why propagatedNativeBuildInputs is not adding pkg-config to PATH when pkgconfig is used in nativeBuildInputs

Yes. So we want to hardcode the path to ``${pkg-config}/bin/pkg-config``?
