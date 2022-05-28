From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnatspec: fix build on darwin
Date: Sat, 28 May 2022 20:56:47 +0000
Message-ID: <175127.rc884177843@nixpkgs.nixlore.dev>
In-Reply-To: <175127.patch.012021659f68@nixpkgs.nixlore.dev>
References: <175127@nixpkgs.nixlore.dev> <175127.patch.012021659f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175127#discussion_r884177843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnatspec/default.nix b/pkgs/development/libraries/libnatspec/default.nix
> @@ -13,12 +13,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ popt ];
>  
> +  propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;

```suggestion
  propagatedBuildInputs = [ libiconv ];
```
libiconv is nil on linux.
