From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: use LINKTYPE=static when building statically
Date: Thu, 20 Jan 2022 13:40:46 +0000
Message-ID: <155487.rc788773419@nixpkgs.nixlore.dev>
In-Reply-To: <155487.rc787745236@nixpkgs.nixlore.dev>
References: <155487@nixpkgs.nixlore.dev> <155487.rc787745236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155487#discussion_r788773419
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -17,6 +17,8 @@ toPerlModule(stdenv.mkDerivation (
>  
>      checkTarget = "test";
>  
> +    LINKTYPE = if stdenv.targetPlatform.isStatic then "static" else "dynamic";

Fixed.
