From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Tue, 12 Oct 2021 20:44:17 +0000
Message-ID: <141296.rc727490273@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc727441635@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc727441635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r727490273
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27466,7 +27466,9 @@ with pkgs;
>  
>    rootlesskit = callPackage ../tools/virtualization/rootlesskit {};
>  
> -  rpcs3 = libsForQt5.callPackage ../misc/emulators/rpcs3 { };
> +  rpcs3 = libsForQt5.callPackage ../misc/emulators/rpcs3 {
> +    gcc = gcc11;

First thing I tried, the big `libsForQt5` prevents that. I'd rather avoid rebuilding Qt...
