From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movine: init at 0.11.0
Date: Tue, 27 Apr 2021 11:01:02 +0000
Message-ID: <120754.rc621100535@nixpkgs.nixlore.dev>
In-Reply-To: <120754.rc620943978@nixpkgs.nixlore.dev>
References: <120754@nixpkgs.nixlore.dev> <120754.rc620943978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120754#discussion_r621100535
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16499,6 +16499,8 @@ in
>  
>    mono-addins = callPackage ../development/libraries/mono-addins { };
>  
> +  movine = callPackage ../development/tools/database/movine { };

Checking out your PR & applying the suggested changes evaluates fine for me.

![grafik](https://user-images.githubusercontent.com/23431373/116230343-d3108280-a757-11eb-8659-71eac389657f.png)

If you want to `callPackage` the default.nix yourself, then you also need to replicate what the `callPackage` in all-packages.nix does.

`nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix { postgresql = postgresql_12; inherit (darwin.apple_sdk.frameworks) Security; }'`
