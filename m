From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapixel: init at 1.0.2
Date: Sun, 17 Jan 2021 13:06:54 +0000
Message-ID: <109567.rc559179035@nixpkgs.nixlore.dev>
In-Reply-To: <109567.patch.a67d49dfefc9@nixpkgs.nixlore.dev>
References: <109567@nixpkgs.nixlore.dev> <109567.patch.a67d49dfefc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109567#discussion_r559179035
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/metapixel/default.nix b/pkgs/tools/graphics/metapixel/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "schani";
> +    repo = "metapixel";
> +    rev = "98ee9daa093b6c334941242e63f90b1c2876eb4f";
> +    fetchSubmodules = true;
> +    sha256 = "0r7n3a6bvcxkbpda4mwmrpicii09iql5z69nkjqygkwxw7ny3309";
> +  };
> +
> +  makeFlags = [ "PREFIX=build" "metapixel" ];

The following should work and you should be able to drop the `installPhase` too with this change:

```suggestion
  makeFlags = [ "PREFIX=$(out)" "metapixel" ];
```
