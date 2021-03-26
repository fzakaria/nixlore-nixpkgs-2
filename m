From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Fri, 26 Mar 2021 13:10:34 +0000
Message-ID: <117545.rc602277165@nixpkgs.nixlore.dev>
In-Reply-To: <117545.r622120631@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.r622120631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602277165
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uwuify/default.nix b/pkgs/tools/text/uwuify/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "Daniel-Liu-c0deb0t";
> +    repo = "uwu";
> +    rev = "v${version}";
> +    sha256 = "0g0xc6133xxbcv19rbvzbpzgygsxkqxydc4v0mpnk97im6nskwhx";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoSha256 = "1v0aldxa31przlq2b6fwnl2grna69gbm33qiaj79cmfng43hyqsy";

Package works on Darwin too, but it needs an extra dependency.

```suggestion
  cargoSha256 = "1v0aldxa31przlq2b6fwnl2grna69gbm33qiaj79cmfng43hyqsy";
  
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
```
