From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Wed, 16 Aug 2023 12:55:48 +0000
Message-ID: <246115.rc1295853329@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1295853329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +          inherit name;
> +
> +          dontUnpack = true;
> +
> +          json = builtins.toJSON value;
> +          passAsFile = [ "json" ];
> +
> +          buildInputs = [ libconfig-generator ];

```suggestion
          nativeBuildInputs = [ libconfig-generator ];
          strictDeps = true;
```

`nativeBuildInputs` should fix cross use.
`strictDeps` applies some restrictions that also apply to cross, so you have a better chance of getting it right.

A bit more is necessary to properly support cross. I'd highly recommend these attrs, whereas my other comment is more optional as I consider a feature with slightly broken cross to be better than no feature at all.
