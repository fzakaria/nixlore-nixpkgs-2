From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rucredstash: init at 0.9.0
Date: Tue, 18 Jan 2022 09:35:14 +0000
Message-ID: <155135.rc786566378@nixpkgs.nixlore.dev>
In-Reply-To: <155135.patch.424e937b7bd8@nixpkgs.nixlore.dev>
References: <155135@nixpkgs.nixlore.dev> <155135.patch.424e937b7bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155135#discussion_r786566378
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rucredstash/default.nix b/pkgs/tools/security/rucredstash/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "rucredstash";
> +    rev = "v${version}";
> +    sha256 = "1jwsj2y890nxpgmlfbr9hms2raspp5h89ykzsh014mf7lb3yxzwg";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [ Security ];

```suggestion
    ++ lib.optional stdenv.isDarwin Security;
```
