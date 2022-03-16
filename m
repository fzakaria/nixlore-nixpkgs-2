From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gost: enable tests
Date: Wed, 16 Mar 2022 19:34:50 +0000
Message-ID: <164444.rc828377731@nixpkgs.nixlore.dev>
In-Reply-To: <164444.patch.2fa8441274da@nixpkgs.nixlore.dev>
References: <164444@nixpkgs.nixlore.dev> <164444.patch.2fa8441274da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164444#discussion_r828377731
X-GitHub-Login: SuperSandro2000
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

Why do we skip all of these?
