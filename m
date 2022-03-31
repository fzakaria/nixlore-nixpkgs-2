From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gost: enable tests
Date: Thu, 31 Mar 2022 23:37:56 +0000
Message-ID: <164444.rc840108092@nixpkgs.nixlore.dev>
In-Reply-To: <164444.rc828377731@nixpkgs.nixlore.dev>
References: <164444@nixpkgs.nixlore.dev> <164444.rc828377731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164444#discussion_r840108092
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gost/default.nix b/pkgs/tools/networking/gost/default.nix
> @@ -13,8 +13,44 @@ buildGoModule rec {
>  
>    vendorSha256 = "1cgb957ipkiix3x0x84c77a1i8l679q3kqykm1lhb4f19x61dqjh";
>  
> -  # Many tests fail.
> -  doCheck = false;
> +  postPatch = ''
> +    substituteInPlace http2_test.go \

Now I'm skipping only the very specific tests that are failing. Better than having all tests disabled?
