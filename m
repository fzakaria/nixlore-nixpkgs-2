From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: fix Perl shebangs on darwin
Date: Mon, 08 May 2023 16:00:32 +0000
Message-ID: <230407.rc1187616426@nixpkgs.nixlore.dev>
In-Reply-To: <230407.patch.660ea2988507@nixpkgs.nixlore.dev>
References: <230407@nixpkgs.nixlore.dev> <230407.patch.660ea2988507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230407#discussion_r1187616426
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
> @@ -13,7 +13,7 @@ perlPackages.buildPerlPackage rec {
>  
>    outputs = [ "out" ];
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [ installShellFiles ] ++ (lib.optional stdenv.isDarwin shortenPerlShebang);

```suggestion
  nativeBuildInputs = [ installShellFiles ] ++ lib.optional stdenv.isDarwin shortenPerlShebang;
```
