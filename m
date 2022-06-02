From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.ppc64.libffi: pull patch to support gcc-12
Date: Thu, 02 Jun 2022 20:11:02 +0000
Message-ID: <175914.rc888374042@nixpkgs.nixlore.dev>
In-Reply-To: <175914.patch.55886c3946b4@nixpkgs.nixlore.dev>
References: <175914@nixpkgs.nixlore.dev> <175914.patch.55886c3946b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175914#discussion_r888374042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
> @@ -21,7 +21,19 @@ stdenv.mkDerivation rec {
>      sha256 = "081nx7wpzds168jbr59m34n6s3lyiq6r8zggvqxvlslsc4hvf3sl";
>    };
>  
> -  patches = [];
> +  patches = []
> +    ++ lib.optional stdenv.hostPlatform.isPower [

```suggestion
  patches = [
```
