From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: fix Perl shebangs on darwin
Date: Sun, 07 May 2023 14:50:30 +0000
Message-ID: <230407.rc1186866767@nixpkgs.nixlore.dev>
In-Reply-To: <230407.rc1186862517@nixpkgs.nixlore.dev>
References: <230407@nixpkgs.nixlore.dev> <230407.rc1186862517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230407#discussion_r1186866767
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
> @@ -13,6 +13,7 @@ perlPackages.buildPerlPackage rec {
>  
>    outputs = [ "out" ];
>  
> +  buildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;

That's not how the [manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-perl-packaging) prescribes it. That said, I do deviate from the manual anyway because it didn't work for me when I put the invocation in `postInstall`.
