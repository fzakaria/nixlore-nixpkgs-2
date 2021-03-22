From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procs: add libiconv to fix build
Date: Mon, 22 Mar 2021 20:45:02 +0000
Message-ID: <117274.rc599061637@nixpkgs.nixlore.dev>
In-Reply-To: <117274.patch.15347ac96526@nixpkgs.nixlore.dev>
References: <117274@nixpkgs.nixlore.dev> <117274.patch.15347ac96526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117274#discussion_r599061637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/procs/default.nix b/pkgs/tools/admin/procs/default.nix
> @@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
>      done
>    '';
>  
> -  buildInputs = lib.optional stdenv.isDarwin Security;
> +  buildInputs = [ libiconv ] ++ lib.optional stdenv.isDarwin Security;

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
```
