From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Tue, 12 Oct 2021 21:31:34 +0000
Message-ID: <141296.rc727519097@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc727441635@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc727441635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r727519097
X-GitHub-Login: IvarWithoutBones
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

Yes! My solution was just using `wrapGAppsHook` manually, instead of `libsForQt5.callPackage`. This seems to have the same end result. Afterwards you can just overwrite the stdenv like you usually would.
