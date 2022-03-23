From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwup: fix darwin #165167 by removing unused dependencies
Date: Wed, 23 Mar 2022 04:14:02 +0000
Message-ID: <165172.rc832831520@nixpkgs.nixlore.dev>
In-Reply-To: <165172.patch.0bd38c47a23f@nixpkgs.nixlore.dev>
References: <165172@nixpkgs.nixlore.dev> <165172.patch.0bd38c47a23f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165172#discussion_r832831520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -48,10 +48,11 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [
>      coreutils
> -    dosfstools
> -    mtools
>      unzip
>      zip
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

```suggestion
  ] ++ lib.optionals doCheck [
```
