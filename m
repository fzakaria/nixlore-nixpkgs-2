From: "PeterZainzinger" <PeterZainzinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 21:32:19 +0000
Message-ID: <109477.rc563360574@nixpkgs.nixlore.dev>
In-Reply-To: <109477.rc563295707@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.rc563295707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563360574
X-GitHub-Login: PeterZainzinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -30,47 +30,44 @@
> [...]
>  , nss
>  , systemd
> +, callPackage
>  }:
>  let
> -  drvName = "flutter-${channel}-${version}";
> +  repository = callPackage ./repository.nix {
> +    inherit src pname version depsSha256;

It builds the dev version but  than the dev version is unusable, flutter --version complains about some file being not writable. I think thats a seperate issue and out of the scope of this one. Everything works fine with the default version.
