From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig: Add CoreFoundation to buildInputs
Date: Sun, 21 Mar 2021 10:22:00 +0000
Message-ID: <98379.rc598255760@nixpkgs.nixlore.dev>
In-Reply-To: <98379.patch.3cb5d8ca8446@nixpkgs.nixlore.dev>
References: <98379@nixpkgs.nixlore.dev> <98379.patch.3cb5d8ca8446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98379#discussion_r598255760
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -73,7 +74,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      expat
> -  ];
> +  ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation;

We don't use `stdenv.lib` anymore. Please use the following and add `lib` at the top of the file

```suggestion
  ] ++ lib.optional stdenv.isDarwin CoreFoundation;
```
