From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: add darwin support
Date: Wed, 28 Dec 2022 12:46:26 +0000
Message-ID: <208061.rc1058324693@nixpkgs.nixlore.dev>
In-Reply-To: <208061.patch.cfe303f7a4e7@nixpkgs.nixlore.dev>
References: <208061@nixpkgs.nixlore.dev> <208061.patch.cfe303f7a4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208061#discussion_r1058324693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2162,7 +2162,9 @@ with pkgs;
>  
>    ### APPLICATIONS/EMULATORS/BSNES
>  
> -  ares = callPackage ../applications/emulators/bsnes/ares { };
> +  ares = darwin.apple_sdk_11_0.callPackage ../applications/emulators/bsnes/ares {
> +    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa OpenAL;

```suggestion
```
