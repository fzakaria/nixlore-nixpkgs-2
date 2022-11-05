From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:42:24 +0000
Message-ID: <189977.rc1014730177@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014365695@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014365695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014730177
X-GitHub-Login: stephank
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

We only need CLTools_Executables for the ARC support library the Swift compiler links in. Swift requires SDK 10.15 at least, so there's no benefit doing it in the 10.12 SDK.
