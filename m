From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replacement: init at 0.4.4
Date: Wed, 12 Aug 2020 06:39:48 +0000
Message-ID: <95210.rc469037063@nixpkgs.nixlore.dev>
In-Reply-To: <95210.patch.32c27ddf5c62@nixpkgs.nixlore.dev>
References: <95210@nixpkgs.nixlore.dev> <95210.patch.32c27ddf5c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95210#discussion_r469037063
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11165,6 +11165,10 @@ in
>  
>    remake = callPackage ../development/tools/build-managers/remake { };
>  
> +  replacement = callPackage ../development/tools/misc/replacement {
> +    inherit (python3Packages) buildPythonApplication isPy3k ruamel_yaml pytest sh;

Perhaps it'd be better to import only `python` or `python3Packages` inside the main expression and remove this line?
