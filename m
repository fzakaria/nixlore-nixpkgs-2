From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] richgo: enable tests
Date: Wed, 20 Apr 2022 19:22:04 +0000
Message-ID: <169061.rc854479552@nixpkgs.nixlore.dev>
In-Reply-To: <169061.rc854175550@nixpkgs.nixlore.dev>
References: <169061@nixpkgs.nixlore.dev> <169061.rc854175550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169061#discussion_r854479552
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/richgo/default.nix b/pkgs/development/tools/richgo/default.nix
> @@ -13,10 +13,12 @@ buildGoModule rec {
> [...]
>  
> -  doCheck = false;
> -
>    subPackages = [ "." ];
>  
> +  postCheck = ''
> +    go test -v --race ./...
> +  '';

![image](https://user-images.githubusercontent.com/5861043/164307002-31ca3ff1-6a9a-4d32-9b4f-6cd351cccf02.png)

![image](https://user-images.githubusercontent.com/5861043/164307414-68e51bbb-532e-4565-a2d4-d40d341b52af.png)
