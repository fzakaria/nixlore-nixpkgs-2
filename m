From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sat, 26 Mar 2022 13:14:56 +0000
Message-ID: <165335.rc835763860@nixpkgs.nixlore.dev>
In-Reply-To: <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835763860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/caneda/default.nix b/pkgs/applications/science/electronics/caneda/default.nix
> @@ -12,7 +12,7 @@ mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ qtbase qttools qtsvg qwt ];
> +  buildInputs = [ qtbase qttools qtsvg libsForQt5.qwt6_1 ];

```suggestion
  buildInputs = [ qtbase qttools qtsvg qwt6_1 ];
```
This package is using libsForQt5 callPackage. We should not input another libsForQt5.
