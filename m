From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Wed, 16 Aug 2023 12:40:58 +0000
Message-ID: <249268.rc1295835546@nixpkgs.nixlore.dev>
In-Reply-To: <249268.patch.66884a491200@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev> <249268.patch.66884a491200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#discussion_r1295835546
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
> @@ -17,23 +17,30 @@ in writeScriptBin "write-darwin-bundle" ''
>  
>      readonly prefix=$1
>      readonly name=$2
> -    readonly exec=$3
> +    readonly execName=''${3%% *} # Before the first space
> +    [[ $3 =~ " " ]] && readonly execArgs=''${3#* } # Everything after the first space

`Exec` entries can have spaces if they’re quoted. I wonder if we’re handling quoting properly at all currently.
