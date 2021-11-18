From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Darwin build for cmigemo and skk-dict
Date: Thu, 18 Nov 2021 20:59:46 +0000
Message-ID: <146521.rc752621245@nixpkgs.nixlore.dev>
In-Reply-To: <146521.patch.443bb33421dc@nixpkgs.nixlore.dev>
References: <146521@nixpkgs.nixlore.dev> <146521.patch.443bb33421dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146521#discussion_r752621245
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
> @@ -25,6 +25,8 @@ let
>      url = "https://raw.githubusercontent.com/skk-dev/dict/8b35d07a7d2044d48b063d2774d9f9d00bb7cb48/SKK-JISYO.assoc";
>      sha256 = "1smcbyv6srrhnpl7ic9nqds9nz3g2dgqngmhzkrdlwmvcpvakp1v";
>    };
> +
> +  iconvBin = if stdenv.isDarwin then libiconv else  buildPackages.stdenv.cc.libc;

```suggestion
  iconvBin = if stdenv.buildPlatform.isDarwin then buildPackages.libiconv else buildPackages.stdenv.cc.libc;
```

same goes for the other package
