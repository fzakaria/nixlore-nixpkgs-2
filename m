From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 10 Oct 2023 19:41:50 +0000
Message-ID: <251527.rc1353243534@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1352713262@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1352713262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1353243534
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -163,6 +151,8 @@ buildGoModule rec {
>    meta = with lib; {
>      homepage = "https://tinygo.org/";
>      description = "Go compiler for small places";
> +    # GDB upstream does not support ARM darwin
> +    badPlatforms = [ "aarch64-darwin" ];

i made gdb optional just for aarch64-darwin
