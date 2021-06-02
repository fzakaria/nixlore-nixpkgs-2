From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mwprocapture: 1.2.4177 -> 1.3.0.4236
Date: Wed, 02 Jun 2021 16:57:53 +0000
Message-ID: <125110.rc644155738@nixpkgs.nixlore.dev>
In-Reply-To: <125110.patch.92d2a0ddeeb5@nixpkgs.nixlore.dev>
References: <125110@nixpkgs.nixlore.dev> <125110.patch.92d2a0ddeeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125110#discussion_r644155738
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
> @@ -14,12 +11,12 @@ let
> [...]
>  
>    src = fetchurl {
>      url = "http://www.magewell.com/files/drivers/ProCaptureForLinux_${version}.tar.gz";
> -    sha256 = "1nf51w9yixpvr767k49sfdb9n9rv5qc72f5yki1mkghbmabw7vys";
> +    sha256 = "1mfgj84km276sq5i8dny1vqp2ycqpvgplrmpbqwnk230d0w3qs74";
>    };
>  
>    nativeBuildInputs = [ kernel.moduleBuildDependencies ];

not related to changes
```suggestion
  nativeBuildInputs = kernel.moduleBuildDependencies;
```
it's already a list
```
nix-repl> :l
Added 14203 variables.

nix-repl> linuxPackages.kernel.moduleBuildDependencies
[ «derivation /nix/store/nn99rfl37w94yn8ripdmlh4ar3iixvmn-libelf-0.8.13.drv» ]
```
