From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 18:54:09 +0000
Message-ID: <189977.rc1014365695@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.8ed924c07a72@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.8ed924c07a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014365695
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -24,16 +15,45 @@ let
> [...]
>        mkdir $out
>        cp -r System usr $out/
>      '';
> +  };
>  
> -    passthru = {
> -      inherit version;
> +  CLTools_Executables = mkSusDerivation {

Does `pkgs/os-specific/darwin/apple-sdk` not need this same treatment? Or are we counting on always using either the source releases or SDK 11?
