From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] augeas: various small improvements
Date: Fri, 09 Dec 2022 06:05:40 +0000
Message-ID: <204097.rc1044117859@nixpkgs.nixlore.dev>
In-Reply-To: <204097.patch.2430ebd34009@nixpkgs.nixlore.dev>
References: <204097@nixpkgs.nixlore.dev> <204097.patch.2430ebd34009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204097#discussion_r1044117859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/augeas/default.nix b/pkgs/tools/system/augeas/default.nix
> @@ -11,10 +11,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  enableParallelBuilding = true;
> +
>    meta = with lib; {
>      description = "Configuration editing tool";
> -    license = licenses.lgpl2;
> -    homepage = "http://augeas.net/";
> +    license = licenses.lgpl2Only;

[nit](http://augeas.net/faq.html#:~:text=Augeas%20is%20distributed,2.1`) [pick](https://github.com/hercules-team/augeas/blob/4f3bbeb3f7823c62292d3c273108a4dd75dfb1ab/COPYING#L3)

```suggestion
    license = licenses.lgpl21Only;
```
