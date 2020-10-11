From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugs: fix build on darwin
Date: Sun, 11 Oct 2020 08:47:57 +0000
Message-ID: <100216.rc502885943@nixpkgs.nixlore.dev>
In-Reply-To: <100216.patch.e010749f41c8@nixpkgs.nixlore.dev>
References: <100216@nixpkgs.nixlore.dev> <100216.patch.e010749f41c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100216#discussion_r502885943
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hugs/default.nix b/pkgs/development/interpreters/hugs/default.nix
> @@ -11,18 +11,42 @@ stdenv.mkDerivation {
> [...]
> +      })
> +      (fetchpatch {
> +        url = "https://github.com/FranklinChen/hugs98-plus-Sep2006/commit/4f323b9ab1fd6c53fe48d72aad4e7fba2ce8850c.patch";
> +        sha256 = "1azzylllbbwvfrdfljk9wvkj8gcqxj3nmxya65xbffkrw1gp3kh2";
>        })
>      ];
>  
> +  buildInputs = [ gcc ];

you probably meant to use gccStdenv ?
